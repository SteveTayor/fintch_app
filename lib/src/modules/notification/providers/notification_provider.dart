import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/route_config.dart";
import "../../../services/api/api_service.dart";
import "../../more/more/views/tawk_view.dart";
import "../model/notification_model.dart";
import "../model/notification_state.dart";

// final notificationsProvider =
//     FutureProvider<List<NotificationModel>>((ref) async {
//   final api = ref.watch(apiServiceProvider);
//   return [];
//   // final raw = await api.getNotifications();  // implements GET /notifications
//   // return raw.map((j) => NotificationModel.fromJson(j)).toList();
// });

/// Service provider
// final notificationServicePrfovider = Provider<NotificationService>((ref) {
//   return NotificationService();
// });

// /// Fetch a notification by ID (used for detail view)
// final notificationByIdProvider =
//     FutureProvider.family<NotificationModel, String>((ref, id) async {
//   final service = ref.read(notificationServiceProvider);
//   return service.fetchNotificationById(id);
// });

/// PROVIDER
final notificationProvider =
    StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  return NotificationNotifier(ref.watch(apiServiceProvider));
});

/// NOTIFIER
class NotificationNotifier extends StateNotifier<NotificationState> {
  NotificationNotifier(this._service) : super(const NotificationState());

  final ApiService _service;
  int _page = 1;
  final int _limit = 20;
  bool _hasMore = true;
  bool _isFetchingMore = false;

  Future<void> fetchNotifications({bool refresh = false}) async {
    debugPrint('fetchNotifications called refresh=$refresh page=$_page');
    if (refresh) {
      _page = 1;
      _hasMore = true;
      state = state.copyWith(
          isLoading: true, notifications: [], errorMessage: null);
    } else {
      if (!_hasMore || _isFetchingMore) return;
      _isFetchingMore = true;
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      debugPrint('-> calling API getNotifications page=$_page limit=$_limit');
      final response =
          await _service.getNotifications(page: _page, limit: _limit);
      final newItems = response.data?.notifications
              ?.map((n) => NotificationModel.fromJson(n.toJson()))
              .toList() ??
          [];
      final total = response.data?.total ?? 0;
      debugPrint(
          '<- API returned: ${response.data?.notifications?.length ?? 0} items');

      state = state.copyWith(
        notifications:
            refresh ? newItems : [...state.notifications, ...newItems],
        isLoading: false,
        errorMessage: null,
        hasMore: newItems.length >= _limit &&
            (state.notifications.length + newItems.length) < total,
        page: refresh ? 2 : _page + 1,
      );

      _hasMore = state.hasMore;
      if (_hasMore && !refresh) _page++;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to fetch notifications: $e',
      );
    } finally {
      _isFetchingMore = false;
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      final response = await _service.markANotificationAsRead(
          id); // Assuming renamed to match previous ApiService
      final updatedNotification = response.data != null
          ? NotificationModel.fromJson(response.data!.toJson())
          : null;
      if (updatedNotification != null) {
        final updatedNotifications = state.notifications.map((n) {
          return n.id == id ? updatedNotification : n;
        }).toList();
        state = state.copyWith(
          notifications: updatedNotifications,
          errorMessage: null,
        );
      }
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to mark notification as read: $e',
      );
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final response = await _service.markAllNotificationsRead();
      if (response.data?.modifiedCount != null &&
          response.data!.modifiedCount! > 0) {
        final updatedNotifications = state.notifications.map((n) {
          return n.copyWith(read: true, readAt: DateTime.now());
        }).toList();
        state = state.copyWith(
          notifications: updatedNotifications,
          errorMessage: null,
        );
      }
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to mark all notifications as read: $e',
      );
    }
  }

  Future<NotificationModel?> getNotificationById(String id) async {
    try {
      final response = await _service.getNotificationById(id);
      final notification = response.data != null
          ? NotificationModel.fromJson(response.data!.toJson())
          : null;

      if (notification != null) {
        final exists = state.notifications.any((n) => n.id == id);
        if (!exists) {
          state = state.copyWith(
            notifications: [...state.notifications, notification],
            errorMessage: null,
          );
        } else {
          final updatedNotifications = state.notifications.map((n) {
            return n.id == id ? notification : n;
          }).toList();
          state = state.copyWith(
            notifications: updatedNotifications,
            errorMessage: null,
          );
        }
        return notification;
      }
      state = state.copyWith(
        errorMessage: 'Notification not found',
      );
      return null;
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to fetch notification: $e',
      );
      return null;
    }
  }

  void onSupportPressed() {
    try {
      log("Support button pressed");
      navigator.pushNamed(TawkChatScreen.routeName);
      // showText("Support coming soon");
    } catch (e, st) {
      log("Support error: $e", stackTrace: st);
    }
  }
}
