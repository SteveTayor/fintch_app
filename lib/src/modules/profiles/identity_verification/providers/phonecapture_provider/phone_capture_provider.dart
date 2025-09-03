// import "dart:async";
// import "dart:developer";

// import "package:camera/camera.dart";
// import "package:flutter/material.dart";
// import "package:flutter_riverpod/flutter_riverpod.dart";
// import "package:google_mlkit_face_detection/google_mlkit_face_detection.dart";
// import "package:permission_handler/permission_handler.dart";

// import "../../../../../configs/route_config.dart";
// import "../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
// import "../../../../../reuseable/utils/show_error.dart";
// import "../../../../../reuseable/utils/show_lenda_dialog.dart";
// import "../../../../../reuseable/utils/show_text.dart";
// import "../../views/components/liveness_dialog.dart";
// import "../../views/components/processing_selfie_camera.dart";

// final photoCaptureProvider = ChangeNotifierProvider(
//   (ref) => PhoneCaptureProvider(),
// );

// enum LivenessAction { blink, turnHeadLeft, turnHeadRight, none }

// enum LivenessStatus { grey, red, green }

// class PhoneCaptureProvider extends ChangeNotifier {
//   CameraController? _cameraController;
//   bool _isProcessing = false;
//   bool _hasPermission = false;
//   List<String> _capturedImagePaths = [];
//   LivenessAction _currentAction = LivenessAction.none;
//   final List<LivenessAction> _actions = [
//     LivenessAction.blink,
//     LivenessAction.turnHeadLeft,
//     LivenessAction.turnHeadRight,
//   ];
//   int _currentActionIndex = 0;
//   final FaceDetector _faceDetector = FaceDetector(
//     options: FaceDetectorOptions(
//       enableClassification: true,
//       enableLandmarks: true,
//       enableTracking: true,
//     ),
//   );
//   bool _livenessStarted = false;
//   LivenessStatus _currentStatus = LivenessStatus.grey;
//   Timer? _statusResetTimer; // Timer to auto-reset red status
//   Timer? _detectionTimer; // Timer for continuous detection
//   bool _verificationStarted = false; // Flag to track when verification begins

//   bool get isProcessing => _isProcessing;
//   bool get hasPermission => _hasPermission;
//   bool get isEnabled =>
//       _hasPermission &&
//       !_isProcessing &&
//       _cameraController != null &&
//       _cameraController!.value.isInitialized;
//   CameraController? get cameraController => _cameraController;
//   List<String> get capturedImagePaths => _capturedImagePaths;
//   LivenessAction get currentAction => _currentAction;
//   String get actionPrompt {
//     switch (_currentAction) {
//       case LivenessAction.blink:
//         return "Please blink your eyes";
//       case LivenessAction.turnHeadLeft:
//         return "Please turn your head to the left";
//       case LivenessAction.turnHeadRight:
//         return "Please turn your head to the right";
//       case LivenessAction.none:
//         return "Preparing liveness check...";
//     }
//   }

//   bool get livenessStarted => _livenessStarted;
//   LivenessStatus get currentStatus => _currentStatus;
//   bool get verificationStarted => _verificationStarted;

//   // Method to update status with auto-reset for red status
//   void _updateStatus(LivenessStatus newStatus) {
//     _statusResetTimer?.cancel();
//     _currentStatus = newStatus;
//     notifyListeners();

//     if (newStatus == LivenessStatus.red) {
//       _statusResetTimer = Timer(const Duration(milliseconds: 1500), () {
//         if (_currentStatus == LivenessStatus.red) {
//           _currentStatus = LivenessStatus.grey;
//           notifyListeners();
//         }
//       });
//     }
//   }

//   Future<void> initializeCamera() async {
//     try {
//       final status = await Permission.camera.request();
//       if (status.isDenied || status.isPermanentlyDenied) {
//         _hasPermission = false;
//         showError(TradeLendaException(
//           "Camera permission is required for liveness check. Please enable it in settings.",
//         ));
//         if (status.isPermanentlyDenied) {
//           await openAppSettings();
//         }
//         return;
//       }

//       _hasPermission = true;

//       final cameras = await availableCameras();
//       if (cameras.isEmpty) {
//         throw TradeLendaException("No cameras available on this device");
//       }

//       _cameraController = CameraController(
//         cameras.firstWhere(
//           (camera) => camera.lensDirection == CameraLensDirection.front,
//           orElse: () => cameras.first,
//         ),
//         ResolutionPreset.high,
//         enableAudio: false,
//       );

//       await _cameraController!.initialize();
//       _currentAction = _actions[0];
//       notifyListeners();
//       // Do not start detection here
//     } catch (e, stackTrace) {
//       log("Camera initialization error: $e", stackTrace: stackTrace);
//       _hasPermission = false;
//       // showError(TradeLendaException("Failed to initialize camera: $e"));
//       notifyListeners();
//     }
//   }

//   void _startContinuousDetection() {
//     _detectionTimer?.cancel();
//     _verificationStarted = true; // Mark verification as started
//     _detectionTimer =
//         Timer.periodic(const Duration(milliseconds: 500), (timer) {
//       if (_livenessStarted &&
//           _verificationStarted &&
//           !_isProcessing &&
//           _cameraController != null &&
//           _cameraController!.value.isInitialized) {
//         _processFrame();
//       }
//     });
//   }

//   Future<void> _processFrame() async {
//     if (_cameraController == null || !_cameraController!.value.isInitialized) {
//       return;
//     }

//     try {
//       final image = await _cameraController!.takePicture();
//       final isActionVerified = await _verifyAction(image);

//       if (isActionVerified) {
//         _updateStatus(LivenessStatus.green);
//         _capturedImagePaths.add(image.path);
//         _currentActionIndex++;
//         if (_currentActionIndex < _actions.length) {
//           _currentAction = _actions[_currentActionIndex];
//           Timer(const Duration(milliseconds: 800), () {
//             _updateStatus(LivenessStatus.grey);
//           });
//         } else {
//           _currentAction = LivenessAction.none;
//           _detectionTimer?.cancel(); // Stop detection
//           await navigator.pushNamed(
//             ProcessingSelfieScreen.routeName,
//             arguments: _capturedImagePaths,
//           );
//           _livenessStarted = false;
//           _verificationStarted = false;
//         }
//       } else if (_currentStatus != LivenessStatus.green) {
//         _updateStatus(LivenessStatus.red);
//         // showError(TradeLendaException("Please perform the action: $actionPrompt"));
//       }
//     } catch (e, stackTrace) {
//       log("Frame processing error: $e", stackTrace: stackTrace);
//       _updateStatus(LivenessStatus.red);
//       showError(TradeLendaException("Failed to process frame: $e"));
//     }
//   }

//   Future<bool> _verifyAction(XFile image) async {
//     try {
//       final inputImage = InputImage.fromFilePath(image.path);
//       final faces = await _faceDetector.processImage(inputImage);
//       if (faces.isEmpty) return false;

//       final face = faces.first;
//       switch (_currentAction) {
//         case LivenessAction.blink:
//           return (face.leftEyeOpenProbability ?? 0) < 0.3 &&
//               (face.rightEyeOpenProbability ?? 0) < 0.3;
//         case LivenessAction.turnHeadLeft:
//           return (face.headEulerAngleY ?? 0) > 15;
//         case LivenessAction.turnHeadRight:
//           return (face.headEulerAngleY ?? 0) < -15;
//         case LivenessAction.none:
//           return false;
//       }
//     } catch (e, stackTrace) {
//       log("Action verification error: $e", stackTrace: stackTrace);
//       return false;
//     }
//   }

//   Future<void> onProceed(BuildContext context) async {
//     final status = await Permission.camera.status;
//     if (status.isGranted) {
//       if (_cameraController == null ||
//           !_cameraController!.value.isInitialized) {
//         await initializeCamera();
//       }
//       if (isEnabled) {
//         _livenessStarted = true;
//         _updateStatus(LivenessStatus.grey);
//         notifyListeners();
//         showLendaDialog(
//           dialog: LivenessStartDialog(
//             onContinue: () {
//               Navigator.pop(context);
//               // Do not start detection here yet
//             },
//           ),
//         );
//       } else {
//         showErrorText("Camera is not ready. Please try again.");
//       }
//     } else if (status.isDenied || status.isPermanentlyDenied) {
//       final newStatus = await Permission.camera.request();
//       _handlePermissionStatus(newStatus);
//       if (newStatus.isGranted) {
//         await initializeCamera();
//         if (isEnabled) {
//           _livenessStarted = true;
//           _updateStatus(LivenessStatus.grey);
//           notifyListeners();
//           showLendaDialog(
//             dialog: LivenessStartDialog(
//               onContinue: () {
//                 Navigator.pop(context);
//                 // Do not start detection here yet
//               },
//             ),
//           );
//         }
//       }
//     }
//   }

//   void _handlePermissionStatus(PermissionStatus status) {
//     switch (status) {
//       case PermissionStatus.granted:
//         _hasPermission = true;
//         break;
//       case PermissionStatus.denied:
//       case PermissionStatus.permanentlyDenied:
//         _hasPermission = false;
//         break;
//       default:
//         _hasPermission = false;
//     }
//     notifyListeners();
//   }

//   void onDismiss() {
//     _livenessStarted = false;
//     _updateStatus(LivenessStatus.grey);
//     _detectionTimer?.cancel(); // Stop detection on dismiss
//     _verificationStarted = false;
//     navigator.pop();
//   }

//   void clear() {
//     _statusResetTimer?.cancel();
//     _detectionTimer?.cancel(); // Stop detection on clear
//     _capturedImagePaths = [];
//     _currentActionIndex = 0;
//     _currentAction = _actions.isNotEmpty ? _actions[0] : LivenessAction.none;
//     _isProcessing = false;
//     _livenessStarted = false;
//     _verificationStarted = false;
//     _updateStatus(LivenessStatus.grey);
//     notifyListeners();
//   }

//   @override
//   void dispose() {
//     _statusResetTimer?.cancel();
//     _detectionTimer?.cancel();
//     _cameraController?.dispose();
//     _faceDetector.close();
//     super.dispose();
//   }

//   // Method to start verification when the first action begins
//   void startVerification() {
//     if (!_verificationStarted && _livenessStarted && _currentActionIndex == 0) {
//       _startContinuousDetection();
//     }
//   }
// }

import "dart:async";
import "dart:developer";
import "dart:io";

import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:google_mlkit_face_detection/google_mlkit_face_detection.dart";
import "package:permission_handler/permission_handler.dart";
import "package:image/image.dart" as img;
import "package:path_provider/path_provider.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../reuseable/utils/show_error.dart";
import "../../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../../services/api/api_service.dart";
import "../../../../../services/storage/key_value_storage.dart";
import "../../../../../services/storage/secure_storage_helper.dart";
import "../../views/components/liveness_dialog.dart";
import "../../views/components/processing_selfie_camera.dart";

final photoCaptureProvider = ChangeNotifierProvider(
  (ref) => PhoneCaptureProvider(ref),
);

enum LivenessAction { blink, turnHeadLeft, turnHeadRight, none }

enum LivenessStatus { grey, red, green }

class PhoneCaptureProvider extends ChangeNotifier {
  final Ref _ref;
  PhoneCaptureProvider(this._ref);
  CameraController? _cameraController;
  bool _hasPermission = false;
  final List<String> _capturedImagePaths = [];
  LivenessAction _currentAction = LivenessAction.none;
  final List<LivenessAction> _actions = [
    LivenessAction.blink,
    LivenessAction.turnHeadLeft,
    LivenessAction.turnHeadRight,
  ];
  int _currentActionIndex = 0;
  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      enableClassification: true,
      enableLandmarks: true,
      enableTracking: true,
    ),
  );

  // Single "running" flag and timers
  bool _livenessStarted = false;
  bool _verificationStarted = false;
  int _failureCount = 0;
  static const int _maxFailures = 5;
  LivenessStatus _currentStatus = LivenessStatus.grey;
  Timer? _statusResetTimer;
  Timer? _detectionTimer;

  bool get hasPermission => _hasPermission;
  CameraController? get cameraController => _cameraController;
  List<String> get capturedImagePaths => _capturedImagePaths;
  LivenessAction get currentAction => _currentAction;
  String get actionPrompt {
    switch (_currentAction) {
      case LivenessAction.blink:
        return "Please blink your eyes";
      case LivenessAction.turnHeadLeft:
        return "Please turn your head to the left";
      case LivenessAction.turnHeadRight:
        return "Please turn your head to the right";
      case LivenessAction.none:
      default:
        return "Preparing liveness check...";
    }
  }

  bool get livenessStarted => _livenessStarted;
  bool get verificationStarted => _verificationStarted;
  LivenessStatus get currentStatus => _currentStatus;
  bool _hasShownPermissionDialog = false;

  /// returns true if permission available, false otherwise
  Future<bool> ensureCameraPermission(BuildContext context) async {
    if (_hasShownPermissionDialog) {
      return _hasPermission; // Avoid showing dialog again
    }
    final before = await Permission.camera.status;
    debugPrint("camera status BEFORE: $before");

    if (before.isGranted) {
      _hasPermission = true;
      return true;
    }

    // Try requesting once (this will show system prompt if available)
    final afterRequest = await Permission.camera.request();
    debugPrint("camera status AFTER request: $afterRequest");

    if (afterRequest.isGranted) {
      _hasPermission = true;
      return true;
    }
    // If we got here the permission is not granted. Handle special states:
    if (afterRequest.isRestricted) {
      // parental control / MDM — inform user they cannot change this here
      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Camera restricted"),
          content: const Text(
            "Camera access is restricted on this device (Screen Time or device management). "
            "You cannot enable it from this app.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                _hasShownPermissionDialog = false; // Reset on dismiss
                Navigator.pop(ctx);
              },
              child: const Text(
                "OK",
              ),
            ),
          ],
        ),
      );
      _hasPermission = false;
      return false;
    }

    // Denied/permanentlyDenied — show explicit dialog and let user open Settings
    _hasShownPermissionDialog = true;
    final open = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        title: const Text("Camera permission required"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("We need camera access to perform the liveness check."),
            const SizedBox(height: 8),
            if (Platform.isIOS)
              const Text(
                  "Open Settings → Privacy → Camera → TradeLenda and enable Camera, "
                  "or open Settings → TradeLenda → Camera and toggle it on."),
            if (!Platform.isIOS)
              const Text(
                  "Open Settings and allow camera permission for this app."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              _hasShownPermissionDialog = false; // Reset on dismiss
              Navigator.pop(ctx); // Use context from parameter
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              _hasShownPermissionDialog = false; // Reset on dismiss
              // Navigator.pop(ctx, true);
              Navigator.of(ctx).pop(true);
            },
            child: const Text(
              "Open Settings",
            ),
          ),
        ],
      ),
    );

    // if (open == true) {
    //   final didOpen = await openAppSettings();
    //   debugPrint("openAppSettings returned: $didOpen");
    // }
    if (open == true) {
      final didOpen = await openAppSettings();
      debugPrint("openAppSettings returned: $didOpen");
      // Update permission status after returning from Settings
      _hasPermission = await Permission.camera.status.isGranted;
    } else {
      _hasPermission = false;
    }

    notifyListeners();
    return _hasPermission;

    // return false;
  }

  /// Dispose only the camera controller (called after complete)
  void disposeCamera() {
    _detectionTimer?.cancel();
    _cameraController?.dispose();
    _cameraController = null;
    notifyListeners();
  }

  /// Update status and auto-reset red
  void _updateStatus(LivenessStatus newStatus) {
    _statusResetTimer?.cancel();
    _currentStatus = newStatus;
    notifyListeners();
    if (newStatus == LivenessStatus.red) {
      _statusResetTimer = Timer(const Duration(milliseconds: 1500), () {
        if (_currentStatus == LivenessStatus.red) {
          _currentStatus = LivenessStatus.grey;
          notifyListeners();
        }
      });
    }
  }

  /// Ensure camera permission and initialize
  Future<void> initializeCamera(BuildContext context) async {
    final ok = await ensureCameraPermission(context);
    if (!ok) {
      _hasPermission = false;
      notifyListeners();
      return;
    }

    _hasPermission = true;

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        showError(TradeLendaException("No cameras available on this device"));
        notifyListeners();
        return;
      }

      _cameraController = CameraController(
        cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.front,
          orElse: () => cameras.first,
        ),
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();

      _currentActionIndex = 0;
      _currentAction = _actions.first;
      notifyListeners();
    } catch (e, st) {
      log(r"Camera init error: $e", stackTrace: st);
      // showError(TradeLendaException("Failed to initialize camera."));
      _hasPermission = false;
      notifyListeners();
    }
  }

  /// Process frames periodically

  Future<void> _processFrame() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      final image = await _cameraController!.takePicture();
      final ok = await _verifyAction(image);
      if (ok) {
        _failureCount = 0;
        _updateStatus(LivenessStatus.green);
        _capturedImagePaths.add(image.path);

        // Upload image after capture
        try {
          final displayName =
              await SecureStorageHelper.instance.getBiometricDisplayName();

          // Fallback if no name is stored
          final fileName = displayName?.replaceAll(" ", "_").toLowerCase() ??
              "anonymous_user";
          final docNumber = DateTime.now()
              .millisecondsSinceEpoch
              .toString()
              .substring(7); // Last 6 digits for uniqueness
          final docType = "IMG_$docNumber";
          final apiService = _ref.read(apiServiceProvider);
          final file = File(image.path);
// Validate file
          if (!file.existsSync()) {
            throw TradeLendaException(
                "Captured image does not exist: ${file.path}");
          }
          final fileSize = file.lengthSync();
          if (fileSize == 0) {
            throw TradeLendaException("Captured image is empty: ${file.path}");
          }

          // Convert to JPEG if needed (camera might save as different format)
          File uploadFile = file;
          final ext = image.path.split(".").last.toLowerCase();
          if (ext != "jpg" && ext != "jpeg") {
            log("Converting image to JPEG: ${image.path}");
            final imageBytes = await file.readAsBytes();
            final decodedImage = img.decodeImage(imageBytes);
            if (decodedImage == null) {
              throw TradeLendaException(
                  "Failed to decode captured image: ${image.path}");
            }
            final tempDir = await getTemporaryDirectory();
            final tempPath = "${tempDir.path}/${docType}.jpg";
            final jpegFile = File(tempPath)
              ..writeAsBytesSync(img.encodeJpg(decodedImage, quality: 85));
            uploadFile = jpegFile;
          }

          // Upload the image
          final errorMsg = "Failed to upload liveness image. Please try again.";
          log("Uploading liveness image: path=${uploadFile.path}, size=${uploadFile.lengthSync()} bytes, docType=$docType");
          final uploadedUrl = await apiService.uploadLivenessCheckDocument(
            docType: docType,
            file: uploadFile,
            errorMsg: errorMsg,
          );
          log("Uploaded liveness image to: $uploadedUrl");

          // Save uploaded URL to local storage (optional)
          // final previousUrls = KeyValueStorage.instance
          //         .read<List<dynamic>>("liveness_uploaded_urls") ??
          //     [];
          // await KeyValueStorage.instance
          //     .write("liveness_uploaded_urls", [...previousUrls, uploadedUrl]);
        } catch (e, st) {
          log("Liveness image upload failed: $e", stackTrace: st);
          // optionally notify UI with error
        }
        // save image path to local key-storage
        final previousPaths =
            KeyValueStorage.instance.read<List<dynamic>>("liveness_images") ??
                [];
        final updatedPaths = [...previousPaths, image.path];
        await KeyValueStorage.instance.write("liveness_images", updatedPaths);

        _nextActionOrComplete();
      } else {
        _failureCount = 0;
        _updateStatus(LivenessStatus.red);
      }
    } catch (e, st) {
      log(r"Frame error: $e", stackTrace: st);
      _failureCount++;
      if (_failureCount >= _maxFailures) {
        _stopLiveness();
        // showErrorText(
        //   "Multiple errors occurred. Please check your camera and lighting.",
        // );
      } else {
        _updateStatus(LivenessStatus.red);
      }
    }
  }

  /// Verify blink or head turn
  Future<bool> _verifyAction(XFile file) async {
    final input = InputImage.fromFilePath(file.path);
    final faces = await _faceDetector.processImage(input);
    if (faces.isEmpty) return false;
    final face = faces.first;
    switch (_currentAction) {
      case LivenessAction.blink:
        return (face.leftEyeOpenProbability ?? 1) < 0.3 &&
            (face.rightEyeOpenProbability ?? 1) < 0.3;
      case LivenessAction.turnHeadLeft:
        return (face.headEulerAngleY ?? 0) > 15;
      case LivenessAction.turnHeadRight:
        return (face.headEulerAngleY ?? 0) < -15;
      case LivenessAction.none:
      default:
        return false;
    }
  }

  /// Move to next action or finish
  void _nextActionOrComplete() {
    _currentActionIndex++;
    if (_currentActionIndex < _actions.length) {
      _currentAction = _actions[_currentActionIndex];
      Timer(const Duration(milliseconds: 500), () {
        _updateStatus(LivenessStatus.grey);
      });
    } else {
      _currentAction = LivenessAction.none;
      _stopLiveness();
      // ❗ Dispose camera before navigating to next screen
      disposeCamera();

      navigator.pushReplacementNamed(
        ProcessingSelfieScreen.routeName,
      );
    }
    notifyListeners();
  }

  /// Start liveness loop (called after dialog dismiss)
  void startVerification() {
    if (_verificationStarted) return;
    _verificationStarted = true;
    _statusResetTimer?.cancel();
    _updateStatus(LivenessStatus.grey);
    _detectionTimer = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) => _processFrame(),
    );
  }

  Future<void> clearLivenessImageStorage() async {
    await KeyValueStorage.instance.write("liveness_images", []);
  }

  void retrieveStorageImages() {
    final images = KeyValueStorage.instance
            .read<List<dynamic>>("liveness_images")
            ?.cast<String>() ??
        [];
  }

  /// Stop detection
  void _stopLiveness() {
    _detectionTimer?.cancel();
    _verificationStarted = false;
    _livenessStarted = false;
    _updateStatus(LivenessStatus.grey);
    notifyListeners();
  }

  /// Called when user taps "Proceed"
  Future<void> onProceed(BuildContext context) async {
    _hasShownPermissionDialog = false;
    await Future.delayed(Duration(milliseconds: 300));
// 🔒 Re-check permission (in case user revoked it while app was running)
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final granted = await ensureCameraPermission(context);
      if (!granted) {
        showErrorText("Camera permission is required to continue.");
        return;
      }

      // If user enabled it just now, re-initialize
      await initializeCamera(context);
    }

    // 🚨 Ensure camera is initialized
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      showErrorText("Camera is not ready. Please try again.");
      return;
    }

    _livenessStarted = true;
    _updateStatus(LivenessStatus.grey);
    notifyListeners();

    showLendaDialog(
      dialog: LivenessStartDialog(
        onContinue: () {
          Navigator.pop(context);
          // Defer actual detection until UI is visible
        },
      ),
    );
  }

  /// Called when user dismisses
  void onDismiss() {
    _stopLiveness();
    navigator.pop();
  }

  /// Reset everything
  void clear() {
    _statusResetTimer?.cancel();
    _detectionTimer?.cancel();
    _failureCount = 0;
    _capturedImagePaths.clear();
    _currentActionIndex = 0;
    _currentAction = _actions.first;
    _hasPermission = false;
    _livenessStarted = false;
    _verificationStarted = false;
    _updateStatus(LivenessStatus.grey);
    notifyListeners();
  }

  @override
  void dispose() {
    _statusResetTimer?.cancel();
    _detectionTimer?.cancel();
    _cameraController?.dispose();
    _faceDetector.close();
    super.dispose();
  }
}
