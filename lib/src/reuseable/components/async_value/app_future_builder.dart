import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "app_error_state.dart";

class AppFutureBuilder<T> extends StatelessWidget {
  const AppFutureBuilder({
    required this.state,
    required this.loading,
    required this.empty,
    required this.onData,
    this.onError,
    this.onRefreshOrTryAgain,
    super.key,
  });

  final AsyncValue<T> state;
  final Widget loading;
  final Widget empty;
  final Widget Function(T) onData;
  final Widget? Function(Object, StackTrace)? onError;
  final void Function()? onRefreshOrTryAgain;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: state.when(
        loading: () => loading,
        error: onError ??
            (error, stackTrace) {
              final cleanMessage = _mapErrorToUserFriendlyMessage(error);
              return AppErrorState(
                errorMsg: cleanMessage,
                onTryAgain: onRefreshOrTryAgain ?? () {},
              );
            },

        // error: onError ??
        //     (error, stackTrace) => AppErrorState(
        //           errorMsg: error.toString(),
        //           onTryAgain: onRefreshOrTryAgain ?? () {},
        //         ),
        data: (data) {
          if (data == null || (data is List && data.isEmpty)) return empty;

          return onData(data);
//            try {
//     if (data == null || (data is List && data.isEmpty)) return empty;
//     return onData(data);
//   } catch (e, st) {
//     if (onError != null) {
//       final widget = onError!(e, st);
//       if (widget != null) return widget;
//     }
//     final cleanMessage = mapErrorToUserFriendlyMessage(e);
//     return AppErrorState(
//       errorMsg: cleanMessage,
//       onTryAgain: onRefreshOrTryAgain ?? () {},
//     );
//   }
// },
        },
      ),
    );
  }
}

String _mapErrorToUserFriendlyMessage(Object error) {
  final message = error.toString();

  if (message.contains("Too many requests") ||
      message.contains("ThrottlerException:")) {
    return "Too many requests.";
  }

  if (message.contains("SocketException")) {
    return "No internet connection.";
  }

  if (message.contains("TimeoutException")) {
    return "Request timed out. Please try again.";
  }

  return message;
}
