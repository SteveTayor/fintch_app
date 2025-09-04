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
// (full file, modified lifecycle and safe stop helpers)
import "dart:io";
import "dart:async";
import "dart:developer";
import "dart:math" as rand;

import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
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

enum LivenessAction { smile, blink, turnHeadLeft, turnHeadRight, neutral, none }

enum LivenessStatus { grey, red, green }

class PhoneCaptureProvider extends ChangeNotifier {
  final Ref _ref;
  PhoneCaptureProvider(this._ref);
  CameraController? _cameraController;
  bool _hasPermission = false;
  final List<String> _capturedImagePaths = [];
  LivenessAction _currentAction = LivenessAction.none;
  List<LivenessAction> _actions = [];
  final List<LivenessAction> _availableActions = [
    LivenessAction.smile,
    LivenessAction.blink,
    LivenessAction.turnHeadLeft,
    LivenessAction.turnHeadRight,
    LivenessAction.neutral,
  ];
  int _currentActionIndex = 0;
  final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      enableClassification: true,
      enableLandmarks: true,
      enableTracking: true,
      enableContours: true,
      minFaceSize: 0.3,
      performanceMode: FaceDetectorMode.fast,
    ),
  );

  // Single "running" flag and timers
  bool _livenessStarted = false;
  bool _verificationStarted = false;
  int _failureCount = 0;
  static const int _maxFailures = 5;
  LivenessStatus _currentStatus = LivenessStatus.grey;
  Timer? _statusResetTimer;
  bool _waitingForNeutral = false;
  bool _takingPicture = false;
  bool _pictureTaken = false;
  File? _imageFile;
  bool _hasShownPermissionDialog = false;

  // New flag: track stream state to avoid double-stop/start races
  bool _isStreaming = false;

  bool get hasPermission => _hasPermission;
  CameraController? get cameraController => _cameraController;
  List<String> get capturedImagePaths => _capturedImagePaths;
  LivenessAction get currentAction => _currentAction;
  String get actionPrompt {
    switch (_currentAction) {
      case LivenessAction.smile:
        return "Please smile";
      case LivenessAction.blink:
        return "Please blink your eyes";
      case LivenessAction.turnHeadLeft:
        return "Please turn your head to the left";
      case LivenessAction.turnHeadRight:
        return "Please turn your head to the right";
      case LivenessAction.neutral:
        return "Please face the camera";
      case LivenessAction.none:
      default:
        return "Preparing liveness check...";
    }
  }

  bool get livenessStarted => _livenessStarted;
  bool get verificationStarted => _verificationStarted;
  LivenessStatus get currentStatus => _currentStatus;
  bool get pictureTaken => _pictureTaken;
  int get currentActionIndex => _currentActionIndex;

  /// Returns true if permission is available, false otherwise
  Future<bool> ensureCameraPermission(BuildContext context) async {
    if (_hasShownPermissionDialog) {
      return _hasPermission;
    }
    final before = await Permission.camera.status;
    debugPrint("camera status BEFORE: $before");

    if (before.isGranted) {
      _hasPermission = true;
      return true;
    }

    final afterRequest = await Permission.camera.request();
    debugPrint("camera status AFTER request: $afterRequest");

    if (afterRequest.isGranted) {
      _hasPermission = true;
      return true;
    }

    if (afterRequest.isRestricted) {
      _hasShownPermissionDialog = true;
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
                _hasShownPermissionDialog = false;
                Navigator.pop(ctx);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
      _hasPermission = false;
      showErrorText("Camera access is required for verification.");
      return false;
    }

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
              _hasShownPermissionDialog = false;
              Navigator.pop(ctx);
              showErrorText("Camera permission is required for verification.");
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              _hasShownPermissionDialog = false;
              Navigator.of(ctx).pop(true);
            },
            child: const Text("Open Settings"),
          ),
        ],
      ),
    );

    if (open == true) {
      final didOpen = await openAppSettings();
      debugPrint("openAppSettings returned: $didOpen");
      _hasPermission = await Permission.camera.status.isGranted;
    } else {
      _hasPermission = false;
    }

    notifyListeners();
    return _hasPermission;
  }

  /// Safely stop the image stream if it's running. Handles CameraExceptions.
  Future<void> _safeStopImageStream() async {
    try {
      if (_cameraController != null &&
          _cameraController!.value.isInitialized &&
          _cameraController!.value.isStreamingImages) {
        await _cameraController!.stopImageStream();
        debugPrint("safeStopImageStream: stopped");
      }
    } catch (e, st) {
      // Non-fatal: ignore stop errors but log for debugging
      log('Ignored stopImageStream error: $e', stackTrace: st);
    } finally {
      _isStreaming = false;
    }
  }

  /// Dispose only the camera controller (keeps safe stop)
  void disposeCamera() {
    _statusResetTimer?.cancel();
    // Fire-and-forget safe stop (dispose may be sync)
    _safeStopImageStream();
    try {
      _cameraController?.dispose();
    } catch (e, st) {
      log('Error disposing camera controller: $e', stackTrace: st);
    }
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

  /// Shuffle and select three actions
  void _shuffleActions() {
    final random = rand.Random.secure();
    _actions = _availableActions..shuffle(random);
    _actions = _actions.take(3).toList();
    _currentActionIndex = 0;
    _currentAction = _actions.isNotEmpty ? _actions.first : LivenessAction.none;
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
      _shuffleActions();
      notifyListeners();
      startVerification();
    } catch (e, st) {
      log("Camera init error: $e", stackTrace: st);
      _hasPermission = false;
      notifyListeners();
      showErrorText("Failed to initialize camera.");
    }
  }

  /// Start face detection using image stream
  void startVerification() {
    if (_verificationStarted ||
        _cameraController == null ||
        !_cameraController!.value.isInitialized ||
        _isStreaming) return;
    _verificationStarted = true;
    _livenessStarted = true;
    _updateStatus(LivenessStatus.grey);

    try {
      _cameraController!.startImageStream((CameraImage image) async {
        if (!_takingPicture && !_pictureTaken) {
          await _processFrame(image);
        }
      });
      _isStreaming = true;
      debugPrint("Image stream started");
    } catch (e, st) {
      log("startImageStream failed: $e", stackTrace: st);
      // mark not streaming so we can retry later
      _isStreaming = false;
      _verificationStarted = false;
      _livenessStarted = false;
      _updateStatus(LivenessStatus.red);
    }
    notifyListeners();
  }

  /// Process camera image stream
  Future<void> _processFrame(CameraImage image) async {
    try {
      final WriteBuffer allBytes = WriteBuffer();
      for (Plane plane in image.planes) {
        allBytes.putUint8List(plane.bytes);
      }
      final bytes = allBytes.done().buffer.asUint8List();
      final format = image.format.group == ImageFormatGroup.yuv420
          ? InputImageFormat.nv21
          : InputImageFormat.yuv420;

      final inputImage = InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: Platform.isIOS
              ? InputImageRotation.rotation0deg
              : InputImageRotation.rotation270deg,
          format: Platform.isIOS ? InputImageFormat.bgra8888 : format,
          bytesPerRow: image.planes[0].bytesPerRow,
        ),
      );
      // before face detection
      final brightness = bytes.reduce((a, b) => a + b) / bytes.length;
      if (brightness < 50) {
        _failureCount++;
        debugPrint("Image too dark, brightness: $brightness");
        // ... handle failure ...
        showErrorText("Image too dark. Please check your lighting.");
      }
      final faces = await _faceDetector.processImage(inputImage);
      if (faces.isEmpty) {
        _failureCount++;
        if (_failureCount >= _maxFailures) {
          debugPrint("Max failures reached, resetting liveness check");
          await _stopLiveness();
          showErrorText(
              "Multiple errors occurred. Please check your camera and lighting.");
          _failureCount = 0; // Reset to allow retry
          notifyListeners();
          return;
        } else {
          _updateStatus(LivenessStatus.red);
        }
        return;
      }

      final face = faces.first;
      await _checkChallenge(face);
    } catch (e, st) {
      log("Frame error: $e", stackTrace: st);
      _failureCount++;
      if (_failureCount >= _maxFailures) {
        debugPrint("Max failures reached, resetting liveness check");
        await _stopLiveness();
        showErrorText(
            "Multiple errors occurred. Please check your camera and lighting.");
        _failureCount = 0; // Reset to allow retry
        notifyListeners();
      } else {
        _updateStatus(LivenessStatus.red);
      }
    }
  }

  /// Check if the current action is completed
  Future<void> _checkChallenge(Face face) async {
    if (_takingPicture || _pictureTaken) return;

    if (_waitingForNeutral) {
      if (isNeutralPosition(face)) {
        _waitingForNeutral = false;
      } else {
        return;
      }
    }

    bool actionCompleted = false;
    switch (_currentAction) {
      case LivenessAction.smile:
        actionCompleted = (face.smilingProbability ?? 0) > 0.7;
        break;
      case LivenessAction.blink:
        actionCompleted = (face.leftEyeOpenProbability ?? 1) < 0.3 &&
            (face.rightEyeOpenProbability ?? 1) < 0.3;
        break;
      case LivenessAction.turnHeadLeft:
        actionCompleted = (face.headEulerAngleY ?? 0) > 10;
        break;
      case LivenessAction.turnHeadRight:
        actionCompleted = (face.headEulerAngleY ?? 0) < -10;
        break;
      case LivenessAction.neutral:
        actionCompleted = isNeutralPosition(face);
        break;
      case LivenessAction.none:
        return;
    }

    if (actionCompleted) {
      _failureCount = 0;
      _updateStatus(LivenessStatus.green);
      if (_currentAction == LivenessAction.neutral ||
          _currentActionIndex == _actions.length - 1) {
        await _captureAndUploadImage();
      } else {
        _waitingForNeutral = true;
        _currentActionIndex++;
        _currentAction = _actions[_currentActionIndex];
        Timer(const Duration(milliseconds: 500), () {
          _updateStatus(LivenessStatus.grey);
        });
        notifyListeners();
      }
    } else {
      _failureCount++;
      debugPrint(
          "Action $_currentAction not completed, failure count: $_failureCount");
      if (_failureCount >= _maxFailures) {
        debugPrint("Max failures reached, resetting liveness check");
        await _stopLiveness();
        showErrorText(
            "Multiple errors occurred. Please check your camera and lighting.");
        _failureCount = 0; // Reset to allow retry
        notifyListeners();
      } else {
        _updateStatus(LivenessStatus.red);
      }
    }
  }

  /// Check if the face is in a neutral position
  bool isNeutralPosition(Face face) {
    return (face.smilingProbability == null ||
            face.smilingProbability! < 0.6) &&
        (face.leftEyeOpenProbability == null ||
            face.leftEyeOpenProbability! > 0.6) &&
        (face.rightEyeOpenProbability == null ||
            face.rightEyeOpenProbability! > 0.6) &&
        (face.headEulerAngleY == null ||
            (face.headEulerAngleY! > -10 && face.headEulerAngleY! < 10));
  }

  /// Capture image and upload to backend
  Future<void> _captureAndUploadImage() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized)
      return;

    _takingPicture = true;
    notifyListeners();

    try {
      final XFile file = await _cameraController!.takePicture();
      _imageFile = File(file.path);
      _capturedImagePaths.add(file.path);
      _pictureTaken = true;

      final directory = await getApplicationDocumentsDirectory();
      final imagePath = '${directory.path}/captured_image.jpg';
      await _imageFile?.copy(imagePath);

      await sendImageForLivenessCheck();

      // Use safe stop + teardown
      await _stopLiveness();
      disposeCamera();

      unawaited(
          navigator.pushReplacementNamed(ProcessingSelfieScreen.routeName));
    } catch (e, st) {
      log("Image capture error: $e", stackTrace: st);
      _takingPicture = false;
      _pictureTaken = false;
      notifyListeners();
      showErrorText("Failed to capture image. Please try again.");
    }
  }

  /// Upload image to backend
  Future<void> sendImageForLivenessCheck() async {
    if (_imageFile == null) return;

    try {
      final displayName =
          await SecureStorageHelper.instance.getBiometricDisplayName();
      final fileName =
          displayName?.replaceAll(" ", "_").toLowerCase() ?? "anonymous_user";
      final docNumber =
          DateTime.now().millisecondsSinceEpoch.toString().substring(7);
      final docType = "IMG_$docNumber";
      final apiService = _ref.read(apiServiceProvider);
      final file = _imageFile!;

      if (!file.existsSync()) {
        throw TradeLendaException(
            "Captured image does not exist: ${file.path}");
      }
      final fileSize = file.lengthSync();
      if (fileSize == 0) {
        throw TradeLendaException("Captured image is empty: ${file.path}");
      }

      File uploadFile = file;
      final ext = file.path.split(".").last.toLowerCase();
      if (ext != "jpg" && ext != "jpeg") {
        log("Converting image to JPEG: ${file.path}");
        final imageBytes = await file.readAsBytes();
        final decodedImage = img.decodeImage(imageBytes);
        if (decodedImage == null) {
          throw TradeLendaException(
              "Failed to decode captured image: ${file.path}");
        }
        final tempDir = await getTemporaryDirectory();
        final tempPath = "${tempDir.path}/$docType.jpg";
        final jpegFile = File(tempPath)
          ..writeAsBytesSync(img.encodeJpg(decodedImage, quality: 85));
        uploadFile = jpegFile;
      }

      final errorMsg = "Failed to upload liveness image. Please try again.";
      log("Uploading liveness image: path=${uploadFile.path}, size=${uploadFile.lengthSync()} bytes, docType=$docType");
      final uploadedUrl = await apiService.uploadLivenessCheckDocument(
        docType: docType,
        file: uploadFile,
        errorMsg: errorMsg,
      );
      log("Uploaded liveness image to: $uploadedUrl");

      final previousPaths =
          KeyValueStorage.instance.read<List<dynamic>>("liveness_images") ?? [];
      final updatedPaths = [...previousPaths, _imageFile!.path];
      await KeyValueStorage.instance.write("liveness_images", updatedPaths);
    } catch (e, st) {
      log("Liveness image upload failed: $e", stackTrace: st);
      showErrorText("Failed to upload liveness image. Please try again.");
    }
  }

  /// Stop detection (now async and safe)
  Future<void> _stopLiveness() async {
    await _safeStopImageStream();
    _verificationStarted = false;
    _livenessStarted = false;
    _waitingForNeutral = false;
    _takingPicture = false;
    _updateStatus(LivenessStatus.grey);
    notifyListeners();
  }

  /// Called when user taps "Proceed"
  Future<void> onProceed(BuildContext context) async {
    _hasShownPermissionDialog = false;
    await Future.delayed(Duration(milliseconds: 300));
    final status = await Permission.camera.status;
    if (!status.isGranted) {
      final granted = await ensureCameraPermission(context);
      if (!granted) {
        showErrorText("Camera permission is required to continue.");
        return;
      }
    }

    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      await initializeCamera(context);
    }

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
          startVerification();
        },
      ),
    );
  }

  /// Called when user taps "Retake"
  Future<void> onRetake(BuildContext context) async {
    _pictureTaken = false;
    _takingPicture = false;
    _currentActionIndex = 0;
    _imageFile = null;
    _capturedImagePaths.clear();
    _shuffleActions();
    await initializeCamera(context);
    notifyListeners();
  }

  /// Called when user dismisses
  Future<void> onDismiss() async {
    await _stopLiveness();
    navigator.pop();
  }

  /// Reset everything
  void clear() {
    _statusResetTimer?.cancel();
    _failureCount = 0;
    _capturedImagePaths.clear();
    _currentActionIndex = 0;
    _hasPermission = false;
    _livenessStarted = false;
    _verificationStarted = false;
    _waitingForNeutral = false;
    _takingPicture = false;
    _pictureTaken = false;
    _imageFile = null;
    _updateStatus(LivenessStatus.grey);
    _shuffleActions();
    // non-blocking safe stop
    _safeStopImageStream();
    notifyListeners();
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

  @override
  void dispose() {
    _statusResetTimer?.cancel();
    // fire-and-forget safe stop; dispose must remain sync
    _safeStopImageStream();
    try {
      _cameraController?.dispose();
    } catch (e, st) {
      log('Error disposing camera controller: $e', stackTrace: st);
    }
    _faceDetector.close();
    super.dispose();
  }
}
