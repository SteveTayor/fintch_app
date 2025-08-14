import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// final connectivityStatusProvider = StreamProvider<ConnectivityResult>((ref) {
//   final connectivity = Connectivity();
//   return connectivity.onConnectivityChanged.map((results) {
//     // Pick the first result, or default to none
//     return results.isNotEmpty ? results.first : ConnectivityResult.none;
//   });
// });

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  final service = ConnectivityService(ref);
  service.init(); // Start listening immediately
  return service;
});

class ConnectivityService {
  final Ref ref;
  ConnectivityService(this.ref);

  final _controller = StreamController<ConnectivityResult>.broadcast();
  ConnectivityResult _lastStatus = ConnectivityResult.none;

  /// Call this once to start monitoring
  void init() {
    Connectivity().onConnectivityChanged.listen((results) {
      final status =
          results.isNotEmpty ? results.first : ConnectivityResult.none;
      _lastStatus = status;
      _controller.add(status); // Emit to listeners
    });
  }

  /// Exposes a broadcast stream of connectivity changes
  Stream<ConnectivityResult> get statusStream => _controller.stream;

  /// Last known status check
  bool get isOffline => _lastStatus == ConnectivityResult.none;

  /// Dispose resources
  void dispose() {
    _controller.close();
  }
}
