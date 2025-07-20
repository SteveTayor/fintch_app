import 'dart:async';

class InactivityService {
  static final InactivityService instance = InactivityService._();
  InactivityService._();

  Timer? _timer;
  final Duration timeout = Duration(minutes: 1);

  void initialize(void Function() onTimeout) {
    _reset(onTimeout);
  }

  void _reset(void Function() onTimeout) {
    _timer?.cancel();
    _timer = Timer(timeout, onTimeout);
  }

  void userActivity(void Function() onTimeout) {
    _reset(onTimeout);
  }

  void cancel() {
    _timer?.cancel();
  }
}
