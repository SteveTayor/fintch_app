import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../services/api/api_service.dart";
import "../model/notification_model.dart";

final notificationsProvider =
    FutureProvider<List<NotificationModel>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  return [];
  // final raw = await api.getNotifications();  // implements GET /notifications
  // return raw.map((j) => NotificationModel.fromJson(j)).toList();
});
