/*
// // data/notifi.dart
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;
//
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print("Handling a background message: ${message.messageId}");
// }
//
// class FirebaseNotificationService {
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   // List of health reminder messages
//   final List<String> healthMessages = [
//     "Hey, did you eat a healthy meal today?",
//     "Have you had enough water today? Stay hydrated!",
//     "Did you get a good night's sleep?",
//     "Taken a moment to stretch or move around?",
//     "How about a quick walk to refresh your mind?",
//     "Did you take your vitamins or medicines today?",
//     "Feeling stressed? Try a quick breathing exercise!",
//     "Have you eaten your fruits and veggies today?",
//     "Got some time for a healthy snack?",
//     "Are you keeping up with your daily exercise?",
//   ];
//
//   int _messageIndex = 0;
//
//   Future<void> init() async {
//     // Initialize Firebase Messaging
//     FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//     // Request permission for notifications (iOS)
//     await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     // Initialize local notifications
//     await _initLocalNotifications();
//
//     // Schedule repeating notifications
//     await _scheduleRepeatingNotifications();
//
//     // Handle foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print('Got a message whilst in the foreground!');
//       print('Message data: ${message.data}');
//
//       if (message.notification != null) {
//         print('Message also contained a notification: ${message.notification}');
//         _showLocalNotification(
//           message.notification!.title ?? "TELYRA",
//           message.notification!.body ?? "New message received",
//         );
//       }
//     });
//   }
//
//   Future<void> _initLocalNotifications() async {
//     tz.initializeTimeZones();
//
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const DarwinInitializationSettings initializationSettingsDarwin =
//     DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );
//
//     const InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: initializationSettingsDarwin,
//     );
//
//     await _flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         // Handle notification tap
//         print('Notification tapped: ${response.payload}');
//       },
//     );
//
//     // Request permissions for Android 13+
//     await _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.requestNotificationsPermission();
//   }
//
//   Future<void> _showLocalNotification(String title, String body) async {
//     const AndroidNotificationDetails androidPlatformChannelSpecifics =
//     AndroidNotificationDetails(
//       'health_channel',
//       'Health Reminders',
//       channelDescription: 'Notifications for health reminders',
//       importance: Importance.max,
//       priority: Priority.high,
//       showWhen: true,
//     );
//
//     const NotificationDetails platformChannelSpecifics =
//     NotificationDetails(android: androidPlatformChannelSpecifics);
//
//     await _flutterLocalNotificationsPlugin.show(
//       _messageIndex,
//       title,
//       body,
//       platformChannelSpecifics,
//       payload: 'health_reminder',
//     );
//   }
//
//   Future<void> _scheduleRepeatingNotifications() async {
//     // Cancel any existing scheduled notifications to avoid duplicates
//     await _flutterLocalNotificationsPlugin.cancelAll();
//
//     // Schedule notifications every 30 minutes
//     for (int i = 0; i < healthMessages.length; i++) {
//       final message = healthMessages[i];
//       final scheduledTime = tz.TZDateTime.now(tz.local).add(Duration(minutes: 30 * i));
//
//       await _flutterLocalNotificationsPlugin.zonedSchedule(
//         i,
//         'TELYRA Health Reminder',
//         message,
//         scheduledTime,
//         const NotificationDetails(
//           android: AndroidNotificationDetails(
//             'health_channel',
//             'Health Reminders',
//             channelDescription: 'Notifications for health reminders',
//             importance: Importance.max,
//             priority: Priority.high,
//           ),
//           iOS: DarwinNotificationDetails(
//             presentAlert: true,
//             presentBadge: true,
//             presentSound: true,
//           ),
//         ),
//         androidAllowWhileIdle: true, // Use this for older versions instead of androidScheduleMode
//         // Remove uiLocalNotificationDateInterpretation for compatibility
//         matchDateTimeComponents: DateTimeComponents.time,
//       );
//     }
//
//     // Reschedule for the next day
//     final nextDay = tz.TZDateTime.now(tz.local).add(Duration(days: 1));
//     await _flutterLocalNotificationsPlugin.zonedSchedule(
//       999, // Unique ID for rescheduling task
//       'TELYRA',
//       'Rescheduling health reminders for tomorrow',
//       tz.TZDateTime(tz.local, nextDay.year, nextDay.month, nextDay.day, 0, 0),
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'health_channel',
//           'Health Reminders',
//           channelDescription: 'Notifications for health reminders',
//           importance: Importance.low,
//           priority: Priority.low,
//         ),
//         iOS: DarwinNotificationDetails(
//           presentAlert: false,
//           presentBadge: false,
//           presentSound: false,
//         ),
//       ),
//       androidAllowWhileIdle: true, // Use this for older versions
//       // Remove uiLocalNotificationDateInterpretation for compatibility
//       matchDateTimeComponents: DateTimeComponents.dateAndTime,
//     ).then((_) => _scheduleRepeatingNotifications());
//   }
// }*/
