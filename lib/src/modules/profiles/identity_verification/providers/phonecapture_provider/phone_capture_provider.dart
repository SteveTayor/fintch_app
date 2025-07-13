import "dart:async";
import "dart:developer";

import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:google_mlkit_face_detection/google_mlkit_face_detection.dart";
import "package:permission_handler/permission_handler.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../reuseable/utils/show_error.dart";
import "../../views/components/processing_selfie_camera.dart";

final photoCaptureProvider = ChangeNotifierProvider(
  (ref) => PhoneCaptureProvider(),
);

enum LivenessAction { blink, turnHeadLeft, turnHeadRight, none }

class PhoneCaptureProvider extends ChangeNotifier {
  CameraController? _cameraController;
  bool _isProcessing = false;
  bool _hasPermission = false;
  List<String> _capturedImagePaths = [];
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

  bool get isProcessing => _isProcessing;
  bool get hasPermission => _hasPermission;
  bool get isEnabled =>
      _hasPermission &&
      !_isProcessing &&
      _cameraController != null &&
      _cameraController!.value.isInitialized;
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
        return "Preparing liveness check...";
    }
  }

  Future<void> initializeCamera() async {
    try {
      final status = await Permission.camera.request();
      if (status.isDenied || status.isPermanentlyDenied) {
        _hasPermission = false;
        showError(TradeLendaException(
          "Camera permission is required for liveness check. Please enable it in settings.",
        ));
        if (status.isPermanentlyDenied) {
          await openAppSettings();
        }
        return;
      }

      _hasPermission = true;

      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw TradeLendaException("No cameras available on this device");
      }

      _cameraController = CameraController(
        cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.front,
          orElse: () => cameras.first,
        ),
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      _currentAction = _actions[0];
      notifyListeners();
    } catch (e, stackTrace) {
      log("Camera initialization error: $e", stackTrace: stackTrace);
      _hasPermission = false;
      showError(TradeLendaException("Failed to initialize camera: $e"));
      notifyListeners();
    }
  }

  Future<bool> _verifyAction(XFile image) async {
    try {
      final inputImage = InputImage.fromFilePath(image.path);
      final faces = await _faceDetector.processImage(inputImage);
      if (faces.isEmpty) return false;

      final face = faces.first;
      switch (_currentAction) {
        case LivenessAction.blink:
          return (face.leftEyeOpenProbability ?? 0) < 0.3 &&
              (face.rightEyeOpenProbability ?? 0) < 0.3;
        case LivenessAction.turnHeadLeft:
          return (face.headEulerAngleY ?? 0) > 15;
        case LivenessAction.turnHeadRight:
          return (face.headEulerAngleY ?? 0) < -15;
        case LivenessAction.none:
          return false;
      }
    } catch (e, stackTrace) {
      log("Action verification error: $e", stackTrace: stackTrace);
      return false;
    }
  }

  Future<void> capturePhoto() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      showError(TradeLendaException("Camera is not initialized"));
      return;
    }

    try {
      _isProcessing = true;
      notifyListeners();

      final image = await _cameraController!.takePicture();
      final isActionVerified = await _verifyAction(image);

      if (isActionVerified) {
        _capturedImagePaths.add(image.path);
        _currentActionIndex++;
        if (_currentActionIndex < _actions.length) {
          _currentAction = _actions[_currentActionIndex];
        } else {
          _currentAction = LivenessAction.none;
          await navigator.pushNamed(
            ProcessingSelfieScreen.routeName,
            arguments: _capturedImagePaths,
          );
        }
      } else {
        showError(
            TradeLendaException("Please perform the action: $actionPrompt"));
      }
    } catch (e, stackTrace) {
      log("Photo capture error: $e", stackTrace: stackTrace);
      showError(TradeLendaException("Failed to capture photo: $e"));
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<void> onProceed() async {
    if (!_hasPermission ||
        _cameraController == null ||
        !_cameraController!.value.isInitialized) {
      showError(TradeLendaException("Camera is not ready. Please try again."));
      return;
    }
    await capturePhoto();
  }

  void onDismiss() {
    navigator.pop();
  }

  void clear() {
    _capturedImagePaths = [];
    _currentActionIndex = 0;
    _currentAction = _actions.isNotEmpty ? _actions[0] : LivenessAction.none;
    _isProcessing = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _faceDetector.close();
    super.dispose();
  }
}
