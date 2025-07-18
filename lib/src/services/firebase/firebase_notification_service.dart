import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "../../configs/route_config.dart";
import "../../modules/home/transaction_receipt/provider/transaction_reciept_provider.dart";
import "../../modules/home/transaction_receipt/state/transaction_receipt_state.dart";
import "../../modules/home/transaction_receipt/views/components/transaction_receipt_widget.dart";
import "../../modules/home/transaction_receipt/views/transaction_receipt_screen.dart";
import "../../modules/invest/invest/provider/investment_provider.dart";
import "../../modules/invest/investment_screen/investment_screen.dart";
import '../../modules/invest/lend_with_tradelenda/lend_with_tradelenda/views/investment_detail_screen.dart';
import "../../modules/loan/loan_detail/providers/loan_detail_provider.dart";
import "../../modules/loan/loan_detail/views/loan_detail_screen.dart";
import '../api/api_service.dart';
import '../firebase/firebase_service.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/api_service.dart';
import '../firebase/firebase_service.dart';
import 'firebase_notification_service.dart';

final firebaseNotificationServiceProvider =
    Provider<FirebaseNotificationService>((ref) {
  final apiService = ref.read(apiServiceProvider);
  final firebaseService = FirebaseService.instance;
  return FirebaseNotificationService(apiService, firebaseService, ref);
});

class FirebaseNotificationService {
  final ApiService _apiService;
  final FirebaseService _firebaseService;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final Ref _ref;

  FirebaseNotificationService(
      this._apiService, this._firebaseService, this._ref);

  Future<void> initialize() async {
    // Request permission
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else {
      print('User declined or has not accepted permission');
    }

    // Get and store FCM token
    String? token = await _firebaseMessaging.getToken();
    print('FCM Token: $token');
    // if (token != null) {
    //   await _apiService
    //       .updateFcmToken(token); // Hypothetical; implement if needed
    // }

    // Handle messages
    FirebaseMessaging.onMessage.listen(_handleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    _firebaseMessaging.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) _handleMessage(message);
    });
  }

  void _handleMessage(RemoteMessage message) {
    final dynamic data = message.data;
    final String? type = data['type'] as String?;
    final String? id = data['id'] as String?;

    if (type == null || id == null) {
      print('Invalid notification payload: ${message.messageId}');
      return;
    }

    switch (type.toLowerCase()) {
      case 'loan':
        _handleLoanNotification(id);
        break;
      case 'investment':
        _handleInvestmentNotification(id);
        break;
      // case 'transfer':
      //   _handleTransferNotification(id);
      // break;
      default:
        print('Unknown notification type: $type');
    }
  }

  void _handleLoanNotification(String id) {
    navigator.pushNamed(
      LoanDetailScreen.routeName,
      arguments: {'id': id},
    );
  }

  void _handleInvestmentNotification(String id) {
    _ref.invalidate(investmentDetailsProvider(id));

    navigator.pushNamed(
      InvestmentDetailsScreen.routeName,
      arguments: {'id': id},
    );
  }

  // void _handleTransferNotification(String id) {
  //   _ref.read(transactionReceiptProvider.notifier).initializeDataFromId(id);

  //   navigator.pushNamed(
  //     TransactionDetailsScreen.routeName,
  //     arguments: TransactionReceiptState(transactionId: id),
  //   );
  // }
}
