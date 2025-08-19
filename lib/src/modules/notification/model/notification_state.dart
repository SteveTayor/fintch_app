import "package:equatable/equatable.dart";

import "notification_model.dart";

/// STATE
class NotificationState extends Equatable {
  final List<NotificationModel> notifications;
  final bool isLoading;
  final String? errorMessage;
  final int page;
  final bool hasMore;

  const NotificationState({
    this.notifications = const [],
    this.isLoading = false,
    this.errorMessage,
    this.page = 1,
    this.hasMore = true,
  });

  int get unreadCount => notifications.where((n) => !n.read).length;

  NotificationState copyWith({
    List<NotificationModel>? notifications,
    bool? isLoading,
    String? errorMessage,
    int? page,
    bool? hasMore,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }

  @override
  List<Object?> get props =>
      [notifications, isLoading, errorMessage, page, hasMore];
}
