import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../views/components/selfie_capture_complete_screen.dart";

final processingSelfieProvider = ChangeNotifierProvider(
  (ref) => ProcessingSelfieProvider(),
);

class ProcessingSelfieProvider extends ChangeNotifier {
  double _progress = 0.0;
  Timer? _progressTimer;

  double get progress => _progress;

  ProcessingSelfieProvider() {
    _startProcessing();
  }

  void _startProcessing() {
    _progressTimer = Timer.periodic(
      const Duration(milliseconds: 100),
      (timer) {
        if (_progress >= 1.0) {
          timer.cancel();
          _onProcessingComplete();
        } else {
          _progress += 0.02; // Increment progress
          notifyListeners();
        }
      },
    );
  }

  void _onProcessingComplete() {
    _progressTimer?.cancel(); // ✅ Safely stop timer
    unawaited(
      navigator.pushReplacementNamed(SelfieCaptureCompleteScreen.routeName),
    );
  }

  @override
  void dispose() {
    _progressTimer?.cancel();
    super.dispose();
  }
}
