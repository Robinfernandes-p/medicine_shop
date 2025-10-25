import 'package:workmanager/workmanager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkManagerService {
  static const String taskName = 'healthNotificationTask';

  // List of 10 conversational health dialogues
  final List<String> dailyDialogues = [
    "Hey, did you eat a healthy meal today?",
    "Have you had enough water today? Stay hydrated!",
    "Did you get a good night's sleep?",
    "Taken a moment to stretch or move around?",
    "How about a quick walk to refresh your mind?",
    "Did you take your vitamins or medicines today?",
    "Feeling stressed? Try a quick breathing exercise!",
    "Have you eaten your fruits and veggies today?",
    "Got some time for a healthy snack?",
    "Are you keeping up with your daily exercise?"
  ];

  static void callbackDispatcher() {
    Workmanager().executeTask((task, inputData) async {
      int? index = inputData?['index'];
      if (index != null && index < 10) {
        String message = Get.find<WorkManagerService>().dailyDialogues[index];
        // Show notification or dialog
        print('WorkManager Task: $message');

        // For foreground: show dialog
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //   Get.dialog(AlertDialog(title: Text('Health Reminder'), content: Text(message)));
        // });
      }
      return Future.value(true);
    });
  }

  Future<void> init() async {
    await Workmanager().initialize(callbackDispatcher);
    await scheduleHourlyNotifications();
  }

  Future<void> scheduleHourlyNotifications() async {
    // Cancel existing tasks
    await Workmanager().cancelByUniqueName(taskName);

    DateTime now = DateTime.now();
    for (int i = 0; i < dailyDialogues.length; i++) {
      DateTime scheduledTime = now.add(Duration(hours: i));
      await Workmanager().registerOneOffTask(
        '$taskName$i',
        taskName,
        inputData: {'index': i},
        initialDelay: Duration(
          hours: scheduledTime.hour - now.hour,
          minutes: scheduledTime.minute - now.minute,
          seconds: scheduledTime.second - now.second,
        ),
        constraints: Constraints(
          networkType: NetworkType.not_required,
        ),
      );
    }
  }
}