import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'rating_tab.dart';
import 'package:flutter/services.dart';
class Question {
  final String question;
  final bool answer;

  Question({required this.question, required this.answer});
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  final List<Question> questions = [
    Question(
      question: "البتراء هي إحدى عجائب الدنيا السبع الجديدة",
      answer: true,
    ),
    Question(
      question: "البحر الميت هو أعلى نقطة على سطح الأرض",
      answer: false,
    ),
    Question(
      question: "وادي رم يُعرف أيضاً بوادي القمر",
      answer: true,
    ),
    Question(
      question: "قلعة الكرك بناها الفراعنة في مصر القديمة",
      answer: false,
    ),
    Question(
      question: "نسبة الملوحة في البحر الميت تصل إلى حوالي 34%",
      answer: true,
    ),
  ];

  int currentQuestion = 0;
  int score = 0;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  bool? selectedAnswer;
  bool isAnswered = false;

  void answerQuestion(bool userAnswer) async {
    if (isAnswered) return;

    setState(() {
      isAnswered = true;
      selectedAnswer = userAnswer;
    });

    final question = questions[currentQuestion];
    
    if (userAnswer == question.answer) {
      setState(() {
        score += 20;
        correctAnswers++;
      });
      await _audioPlayer.play(UrlSource('https://www.genspark.ai/api/files/s/v8dU2gbm'));
    } else {
      setState(() {
        wrongAnswers++;
      });
      await _audioPlayer.play(UrlSource('https://www.genspark.ai/api/files/s/xVoiRujl'));
    }

    await Future.delayed(Duration(milliseconds: 1500));

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        isAnswered = false;
        selectedAnswer = null;
      });
    } else {
      await _audioPlayer.play(UrlSource('https://www.genspark.ai/api/files/s/sgbSG89x'));
      await Future.delayed(Duration(seconds: 1));
      
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => RatingTab(
              score: score,
              correctAnswers: correctAnswers,
              wrongAnswers: wrongAnswers,
              totalQuestions: questions.length,
            ),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final progress = (currentQuestion) / questions.length;

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // الهيدر
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  '🎯 اختبر معلوماتك',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            // المحتوى
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    // شريط التقدم
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerRight,
                        widthFactor: progress,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    // بطاقة السؤال
                    Container(
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'السؤال ${currentQuestion + 1} من ${questions.length}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF667eea),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            question.question,
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black87,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                          // أزرار الإجابة
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: isAnswered ? null : () => answerQuestion(true),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _getButtonColor(true, question.answer),
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    elevation: isAnswered && selectedAnswer == true ? 8 : 2,
                                  ),
                                  child: Text(
                                    '✓ صح',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: isAnswered ? null : () => answerQuestion(false),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _getButtonColor(false, question.answer),
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    elevation: isAnswered && selectedAnswer == false ? 8 : 2,
                                  ),
                                  child: Text(
                                    '✗ خطأ',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getButtonColor(bool buttonValue, bool correctAnswer) {
    if (!isAnswered) {
      return buttonValue ? Color(0xFF4CAF50) : Color(0xFFf44336);
    }

    if (selectedAnswer == buttonValue) {
      // الزر المختار
      return buttonValue == correctAnswer ? Color(0xFF4CAF50) : Color(0xFFf44336);
    }

    if (buttonValue == correctAnswer) {
      // الإجابة الصحيحة
      return Color(0xFF4CAF50);
    }

    // الأزرار الأخرى
    return Colors.grey;
  }
}