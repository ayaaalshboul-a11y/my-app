import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'quiz_screen.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({Key? key}) : super(key: key);

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    // تم التغيير هنا لاستدعاء الفيديو من الـ assets
    // ملاحظة: نستخدم المسار النسبي داخل المشروع وليس المسار الكامل في القرص الصلب C:
    _controller = VideoPlayerController.asset(
      'assets/video1.wmv',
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
      debugPrint('خطأ في تحميل الفيديو من الـ Assets: $e');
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
                  const CircularProgressIndicator(color: Colors.white),
                
                const SizedBox(height: 40),
                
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