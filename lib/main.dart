import 'package:flutter/material.dart';
import 'package:frist_task/core/storage/local_storage.dart';
import 'package:frist_task/intro/splash_screen.dart';
import 'package:hive_flutter/adapters.dart';

Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('users');
  LocalStorage.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
