import "dart:async";
import "dart:developer";

import "package:camera/camera.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../reuseable/utils/show_error.dart";
import "../../views/components/processing_selfie_camera.dart";

final photoCaptureProvider = ChangeNotifierProvider(
  (ref) => PhotoCaptureProvider(),
);

class PhotoCaptureProvider extends ChangeNotifier {
  CameraController? _cameraController;
  bool _isProcessing = false;
  bool _hasPermission = false;
  String? _capturedImagePath;

  bool get isProcessing => _isProcessing;
  bool get hasPermission => _hasPermission;
  bool get isEnabled => _hasPermission && !_isProcessing;
  CameraController? get cameraController => _cameraController;

  Future<void> initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw TradeLendaException("No cameras available");
      }

      _cameraController = CameraController(
        cameras.first,
        ResolutionPreset.high,
      );

      await _cameraController!.initialize();
      _hasPermission = true;
      notifyListeners();
    } catch (e) {
      log(e.toString());
      showError(e);
    }
  }

  Future<void> capturePhoto() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      _isProcessing = true;
      notifyListeners();

      final image = await _cameraController!.takePicture();
      _capturedImagePath = image.path;

      // Navigate to processing screen
      unawaited(navigator.pushNamed(ProcessingSelfieScreen.routeName));
    } catch (e) {
      log(e.toString());
      showError(e);
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<void> onProceed() async {
    await capturePhoto();
  }

  void onDismiss() {
    navigator.pop();
  }

  void clear() {
    _capturedImagePath = null;
    _isProcessing = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }
}
