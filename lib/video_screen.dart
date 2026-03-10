import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'quiz_screen.dart';
import 'package:flutter_tts/flutter_tts.dart'; 

class VideoScreen extends StatefulWidget {
  const VideoScreen({Key? key}) : super(key: key);

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  
  // تعريف محرك الصوت
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _initializeVideo();
    // محاولة النطق التلقائي عند فتح الصفحة
    _speak(); 
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.asset(
      'assets/videos/video1.mp4', 
    );

    try {
      await _controller.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
        _controller.play();

        _controller.addListener(() {
          if (_controller.value.position >= _controller.value.duration) {
            if (mounted) _goToQuiz();
          }
        });
      }
    } catch (e) {
      debugPrint('خطأ في تحميل الفيديو: $e');
    }
  }

  // وظيفة النطق الصوتي المحسنة للويب
  Future<void> _speak() async {
    try {
      // ننتظر قليلاً لضمان تحميل واجهة المتصفح
      await Future.delayed(const Duration(milliseconds: 500));
      
      // ضبط اللغة للعربية العامة (أكثر توافقاً مع جميع المحركات)
      await flutterTts.setLanguage("ar"); 
      await flutterTts.setVolume(1.0);       
      await flutterTts.setPitch(1.0);        
      await flutterTts.setSpeechRate(0.5);   // سرعة نطق هادئة
      
      await flutterTts.speak("مرحباً بكم في معالم الأردن السياحية، استمتعوا بمشاهدة الفيديو");
    } catch (e) {
      debugPrint("خطأ في محرك النطق: $e");
    }
  }

  void _goToQuiz() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const QuizScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    flutterTts.stop(); // إيقاف الصوت فوراً عند الخروج من الصفحة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isInitialized)
                  Column(
                    children: [
                      AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: VideoPlayer(_controller),
                      ),
                      const SizedBox(height: 20),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _controller.value.isPlaying 
                                ? _controller.pause() 
                                : _controller.play();
                          });
                        },
                        icon: Icon(
                          _controller.value.isPlaying 
                              ? Icons.pause_circle_filled 
                              : Icons.play_circle_filled,
                          size: 70,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                else
                  const Column(
                    children: [
                      CircularProgressIndicator(color: Colors.white),
                      SizedBox(height: 10),
                      Text("جاري تحميل الفيديو...", style: TextStyle(color: Colors.white)),
                    ],
                  ),
                
                const SizedBox(height: 40),

                // زر الوصف الصوتي (مفيد جداً في حال حظر المتصفح الصوت التلقائي)
                SizedBox(
                  width: 250,
                  child: ElevatedButton.icon(
                    onPressed: _speak, 
                    icon: const Icon(Icons.volume_up),
                    label: const Text('تشغيل الوصف الصوتي 🔊'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey[800],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                
                SizedBox(
                  width: 250,
                  child: ElevatedButton(
                    onPressed: _goToQuiz,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    child: const Text('بدء الاختبار ✍️', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                
                const SizedBox(height: 15),
                
                SizedBox(
                  width: 250,
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.location_on, color: Colors.white),
                    label: const Text('الرجوع للمعالم 🏛️', style: TextStyle(color: Colors.white)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}