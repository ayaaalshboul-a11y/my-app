import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class QuizTab extends StatefulWidget {
  const QuizTab({Key? key}) : super(key: key);

  @override
  State<QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<QuizTab> {

  @override
  void initState() {
    super.initState();

    // يخلي الشاشة عمودي فقط
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void dispose() {

    // يرجع يسمح بكل الاتجاهات بعد الخروج
    SystemChrome.setPreferredOrientations(
        DeviceOrientation.values);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("صفحة الاختبار"),
      ),
      body: const Center(
        child: Text(
          "صفحة الاختبار جاهزة",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}