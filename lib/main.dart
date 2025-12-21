import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'app/app.dart';
import 'core/notifications/notification_service.dart';
import 'core/theme/theme_cubit.dart';
import 'features/tasks/data/models/task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  // ✅ REGISTER ADAPTER
  Hive.registerAdapter(TaskModelAdapter());
  await NotificationService().initNotifications();
  tz.initializeTimeZones();
  await dotenv.load(fileName: '.env.example');

  runApp(
    BlocProvider(
      create: (_) => ThemeCubit(),
      child: const MyApp(),
    ),
  );
}
