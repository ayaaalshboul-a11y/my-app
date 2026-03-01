import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'splash_screen.dart';

void main() {
  // التأكد من أن جميع خدمات فلاتر جاهزة قبل التشغيل
  WidgetsFlutterBinding.ensureInitialized();
  
  // تفعيل خاصية تدوير الشاشة (طولي وعرضي) بدلاً من تثبيتها
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  
  runApp(const JordanTourismApp());
}

class JordanTourismApp extends StatelessWidget {
  const JordanTourismApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'معالم الأردن السياحية',
      // إخفاء الشريط المزعج الخاص بالـ debug
      debugShowCheckedModeBanner: false,
      
      // إعدادات التصميم والألوان
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14),
        ),
      ),
      
      // ضبط اللغة الأساسية للتطبيق لتكون العربية
      locale: const Locale('ar', 'AR'),
      supportedLocales: const [
        Locale('ar', 'AR'),
        Locale('en', 'US'),
      ],
      
      // تشغيل شاشة البداية أولاً
      home: const SplashScreen(),
   );
 }
}
