import 'package:flutter/material.dart';

class RatingTab extends StatefulWidget {
  // هذه المتغيرات مطلوبة لاستقبال النتيجة من صفحة الاختبار
  final int score;
  final int correctAnswers;
  final int wrongAnswers;
  final int totalQuestions;

  const RatingTab({
    super.key,
    required this.score,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.totalQuestions,
  });

  @override
  State<RatingTab> createState() => _RatingTabState();
}

class _RatingTabState extends State<RatingTab> {
  int _userStars = 0; // عدد النجوم المختارة

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("النتيجة وتقييمك"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // عرض النتيجة التي حصل عليها المستخدم في الاختبار
            Text(
              "نتيجتك النهائية: ${widget.score}%",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("إجابات صحيحة: ${widget.correctAnswers}"),
            const SizedBox(height: 30),
            
            const Text(
              "ما تقييمك للتطبيق؟",
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 10),
            
            // نظام النجوم التفاعلي
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      _userStars = index + 1; // تحديد عدد النجوم عند الضغط
                    });
                  },
                  icon: Icon(
                    index < _userStars ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 40,
                  ),
                );
              }),
            ),
            
            const SizedBox(height: 20),
            Text(
              "لقد اخترت $_userStars نجوم",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // رسالة شكر عند الإرسال
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("شكراً لتقييمك الرائع!")),
                );
              },
              child: const Text("إرسال التقييم"),
            ),
          ],
        ),
      ),
    );
  }
}