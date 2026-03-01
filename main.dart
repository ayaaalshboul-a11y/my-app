




import 'package:flutter/material.dart';
import 'splash_screen.dart'; // أو الصفحة التي تريد أن يبدأ بها التطبيق

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'معالم الأردن',
      // هنا نقوم بتحديد الصفحة الأولى التي ستفتح عند تشغيل التطبيق
      home: const SplashScreen(), 
    );
  }
}