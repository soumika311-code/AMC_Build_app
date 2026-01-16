import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const AMCApp());
}

class AMCApp extends StatelessWidget {
  const AMCApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AMC Reminder',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}
