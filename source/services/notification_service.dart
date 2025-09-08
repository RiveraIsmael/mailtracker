import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    await _messaging.requestPermission();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Manejo de notificaciones push en primer plano
    });
  }

  Future<void> sendNotification(String title, String body) async {
    // Implementación para enviar notificaciones locales o push
  }
}
