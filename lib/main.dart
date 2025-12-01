import 'package:cfc_student_app/LoginScreen.dart';
import 'package:cfc_student_app/Models/Member.dart';
import 'package:cfc_student_app/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MemberAdapter());
  await Hive.openBox<Member>('members');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      home: Scaffold(
        body: SplashScreen(),
      ),
    );
  }
}
