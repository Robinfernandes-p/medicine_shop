import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:presai/homepage%20butons/CartController.dart';
import 'firebase_options.dart';
import 'homepage butons/splash_screen.dart';

// List of reminder messages
final List<String> reminderMessages = [
  "Hey, did you eat a healthy meal today?",
  "Have you had enough water today? Stay hydrated!",
  "Did you get a good night's sleep?",
  "Taken a moment to stretch or move around?",
  "How about a quick walk to refresh your mind?",
  "Did you take your vitamins or medicines today?",
  "Feeling stressed? Try a quick breathing exercise!",
  "Have you eaten your fruits and veggies today?",
  "Got some time for a healthy snack?",
  "Are you keeping up with your daily exercise?",
];

// Background message handler for Firebase
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
}

// Notification service class
class FirebaseNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // Request notification permissions
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    // Initialize local notifications
    const AndroidInitializationSettings androidInitializationSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
    InitializationSettings(android: androidInitializationSettings);
    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(message);
    });

    // Handle background messages when the app is opened from a notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Notification clicked: ${message.messageId}');
    });

    // Schedule local notifications every 10 minutes
    _schedulePeriodicNotifications();
  }

  // Show local notification
  Future<void> _showLocalNotification(RemoteMessage? message) async {
    final String randomMessage =
    reminderMessages[Random().nextInt(reminderMessages.length)];

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'reminder_channel',
      'Reminder Notifications',
      channelDescription: 'Daily health reminders every 10 minutes',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      Random().nextInt(1000), // Unique ID for each notification
      'TELYRA Health Reminder',
      randomMessage,
      platformChannelSpecifics,
      payload: 'health_reminder',
    );
  }

  // Schedule periodic notifications every 10 minutes
  void _schedulePeriodicNotifications() {
    Timer.periodic(Duration(minutes: 10), (timer) async {
      final String randomMessage =
      reminderMessages[Random().nextInt(reminderMessages.length)];

      const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
        'reminder_channel',
        'Reminder Notifications',
        channelDescription: 'Daily health reminders every 10 minutes',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: true,
      );

      const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);

      await _flutterLocalNotificationsPlugin.show(
        Random().nextInt(1000),
        'TELYRA Health Reminder',
        randomMessage,
        platformChannelSpecifics,
        payload: 'health_reminder',
      );
    });
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set up background message handler
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize FCM and local notifications
  final notificationService = FirebaseNotificationService();
  await notificationService.init();

  Get.put(CartController());

  runApp(TelyraApp());
}

class TelyraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'TELYRA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Roboto',https://webnox.in/
      ),
      home: MedicalSplashScreen(),
    );
  }
}