import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import 'app/app.dart';
import 'core/notifications/notification_service.dart';
import 'features/tasks/data/models/task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  // ✅ REGISTER ADAPTER
  Hive.registerAdapter(TaskModelAdapter());
  await NotificationService().init();

  runApp(const QuickTaskApp());
}
