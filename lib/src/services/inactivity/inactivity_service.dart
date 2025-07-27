// import 'dart:async';

// class InactivityService {
//   static final InactivityService instance = InactivityService._();
//   InactivityService._();

//   Timer? _timer;
//   final Duration timeout = Duration(minutes: 10);

//   void initialize(void Function() onTimeout) {
//     _reset(onTimeout);
//   }

//   void _reset(void Function() onTimeout) {
//     _timer?.cancel();
//     _timer = Timer(timeout, onTimeout);
//   }

//   void userActivity(void Function() onTimeout) {
//     _reset(onTimeout);
//   }

//   void cancel() {
//     _timer?.cancel();
//   }
// }
import "dart:async";

import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";

import "../../modules/authentication/login/views/login_screen.dart";
import "../../modules/authentication/sign_up/views/sign_up_screen.dart";
import "../../modules/onboarding/views/onboarding_screen.dart";



class InactivityService {
  static final InactivityService instance = InactivityService._();
  InactivityService._();

  Timer? _timer;
  Timer? _warningTimer;
  Timer? _countdownTimer;
  CancelFunc? _currentToast;

  final Duration timeout = Duration(seconds: 40); // was: Duration(minutes: 3)
  final Duration warningTime =
      Duration(seconds: 20); // was: Duration(seconds: 150)

  void initialize(
    void Function() onTimeout, {
    void Function(int remainingSeconds)? onWarning,
  }) {
    _reset(onTimeout, onWarning: onWarning);
  }

  void _reset(
    void Function() onTimeout, {
    void Function(int remainingSeconds)? onWarning,
  }) {
    _timer?.cancel();
    _warningTimer?.cancel();
    _countdownTimer?.cancel();
    _currentToast?.call();

    if (onWarning != null) {
      _warningTimer = Timer(warningTime, () {
        _startWarningCountdown(onTimeout, onWarning);
      });
    }

    _timer = Timer(timeout, onTimeout);
  }

  void _startWarningCountdown(
    void Function() onTimeout,
    void Function(int remainingSeconds) onWarning,
  ) {
    int remainingSeconds =
        (timeout.inMilliseconds - warningTime.inMilliseconds) ~/ 1000;

    _currentToast = BotToast.showText(
      text: "Session will expire in $remainingSeconds seconds.",
      duration:
          Duration(seconds: remainingSeconds <= 10 ? remainingSeconds : 10),
    );

    _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      remainingSeconds--;

      if (remainingSeconds <= 0) {
        timer.cancel();
        _currentToast?.call();
        onTimeout();
        return;
      }

      if (remainingSeconds % 5 == 0 || remainingSeconds <= 10) {
        _currentToast?.call();
        _currentToast = BotToast.showText(
          text: "Session will expire in $remainingSeconds seconds.",
          duration: Duration(seconds: remainingSeconds <= 10 ? 1 : 5),
        );
      }

      onWarning(remainingSeconds);
    });
  }

  void _extendSession(void Function() onTimeout) {
    _countdownTimer?.cancel();
    _currentToast?.call();

    BotToast.showText(
      text: "Session extended successfully",
      contentColor: Colors.green,
      duration: Duration(seconds: 2),
    );

    _reset(onTimeout, onWarning: (seconds) {
      _startWarningCountdown(onTimeout, (s) {});
    });
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  void userActivity(
    void Function() onTimeout, {
    void Function(int remainingSeconds)? onWarning,
  }) {
    // Always reset timers, even during countdown, to allow session extension
    _countdownTimer?.cancel();
    _currentToast?.call();
    _reset(onTimeout, onWarning: onWarning);
  }

  void cancel() {
    _timer?.cancel();
    _warningTimer?.cancel();
    _countdownTimer?.cancel();
    _currentToast?.call();
  }
}
// class InactivityService {
//   static final InactivityService instance = InactivityService._();
//   InactivityService._();

//   Timer? _timer;
//   Timer? _warningTimer;
//   Timer? _countdownTimer;
//   CancelFunc? _currentToast;

//   final Duration timeout = Duration(minutes: 3); // Reduced from 10 minutes
//   final Duration warningTime =
//       Duration(seconds: 150); // 2.5 minutes (30 seconds before logout)

//   void initialize(
//     void Function() onTimeout, {
//     void Function(int remainingSeconds)? onWarning,
//   }) {
//     _reset(onTimeout, onWarning: onWarning);
//   }

//   void _reset(
//     void Function() onTimeout, {
//     void Function(int remainingSeconds)? onWarning,
//   }) {
//     _timer?.cancel();
//     _warningTimer?.cancel();
//     _countdownTimer?.cancel();
//     _currentToast?.call();

//     // Set warning timer (30 seconds before logout)
//     if (onWarning != null) {
//       _warningTimer = Timer(warningTime, () {
//         _startWarningCountdown(onTimeout, onWarning);
//       });
//     }

//     // Set main logout timer
//     _timer = Timer(timeout, onTimeout);
//   }

//   void _startWarningCountdown(
//     void Function() onTimeout,
//     void Function(int remainingSeconds) onWarning,
//   ) {
//     int remainingSeconds =
//         (timeout.inMilliseconds - warningTime.inMilliseconds) ~/ 1000;

//     // Show initial warning toast
//     _showWarningToast(remainingSeconds, onTimeout);

//     // Start countdown
//     _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//       remainingSeconds--;

//       if (remainingSeconds <= 0) {
//         timer.cancel();
//         _currentToast?.call();
//         onTimeout();
//         return;
//       }

//       // Update the toast every 5 seconds to avoid spam
//       if (remainingSeconds % 5 == 0 || remainingSeconds <= 10) {
//         _currentToast?.call();
//         _showWarningToast(remainingSeconds, onTimeout);
//       }

//       onWarning(remainingSeconds);
//     });
//   }

//   void _showWarningToast(int remainingSeconds, void Function() onTimeout) {
//     String timeDisplay = _formatTime(remainingSeconds);

//     // _currentToast = BotToast.showCustomNotification(
//     //   duration: Duration(seconds: remainingSeconds <= 10 ? 1 : 5),
//     //   toastBuilder: (cancelFunc) => InactivityWarningCard(
//     //     remainingTime: timeDisplay,
//     //     onStayActive: () {
//     //       cancelFunc();
//     //       _extendSession(onTimeout);
//     //     },
//     //     onLogout: () {
//     //       cancelFunc();
//     //       onTimeout();
//     //     },
//     //   ),
//     // );
//   }

//   void _extendSession(void Function() onTimeout) {
//     _countdownTimer?.cancel();
//     _currentToast?.call();

//     // Show success feedback
//     BotToast.showText(
//       text: "Session extended successfully",
//       contentColor: Colors.green,
//       duration: Duration(seconds: 2),
//     );

//     // Reset the timer
//     _reset(onTimeout, onWarning: (seconds) {
//       // Restart warning system
//       _startWarningCountdown(onTimeout, (s) {});
//     });
//   }

//   String _formatTime(int seconds) {
//     int minutes = seconds ~/ 60;
//     int secs = seconds % 60;
//     return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
//   }

//   void userActivity(
//     void Function() onTimeout, {
//     void Function(int remainingSeconds)? onWarning,
//   }) {
//     // Only reset if user is not currently in warning state
//     if (_countdownTimer == null || !_countdownTimer!.isActive) {
//       _reset(onTimeout, onWarning: onWarning);
//     }
//   }

//   void cancel() {
//     _timer?.cancel();
//     _warningTimer?.cancel();
//     _countdownTimer?.cancel();
//     _currentToast?.call();
//   }
// }

// // Custom warning card widget for BotToast
// class InactivityWarningCard extends StatelessWidget {
//   final String remainingTime;
//   final VoidCallback onStayActive;
//   final VoidCallback onLogout;

//   const InactivityWarningCard({
//     Key? key,
//     required this.remainingTime,
//     required this.onStayActive,
//     required this.onLogout,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: Offset(0, 4),
//           ),
//         ],
//         border: Border.all(color: Colors.orange.shade200, width: 2),
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // Header
//             Row(
//               children: [
//                 Container(
//                   padding: EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.orange.shade100,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.timer_off,
//                     color: Colors.orange.shade700,
//                     size: 24,
//                   ),
//                 ),
//                 SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Session Expiring",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       Text(
//                         "Due to inactivity",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Countdown display
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.red.shade50,
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(color: Colors.red.shade200),
//                   ),
//                   child: Text(
//                     remainingTime,
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.red.shade700,
//                       fontFamily: "monospace",
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             SizedBox(height: 16),

//             // Actions
//             Row(
//               children: [
//                 Expanded(
//                   child: TextButton(
//                     onPressed: onLogout,
//                     style: TextButton.styleFrom(
//                       foregroundColor: Colors.red.shade600,
//                       padding: EdgeInsets.symmetric(vertical: 12),
//                     ),
//                     child: Text("Logout Now"),
//                   ),
//                 ),
//                 SizedBox(width: 12),
//                 Expanded(
//                   flex: 2,
//                   child: ElevatedButton(
//                     onPressed: onStayActive,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade600,
//                       foregroundColor: Colors.white,
//                       padding: EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child: Text(
//                       "Stay Active",
//                       style: TextStyle(fontWeight: FontWeight.w600),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
