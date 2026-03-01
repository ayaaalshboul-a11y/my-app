import 'package:flutter/material.dart';
import 'video_screen.dart';
import 'package:flutter/services.dart';

class Landmark {
  final String name;
  final String image;
  final String shortDesc;
  final String description;
  final List<String> info;

  Landmark({
    required this.name,
    required this.image,
    required this.shortDesc,
    required this.description,
    required this.info,
  });
}

class HomeTab extends StatelessWidget {
  HomeTab({Key? key}) : super(key: key);

  // تحديث القائمة لاستخدام الصور المحلية الجديدة
  final List<Landmark> landmarks = [
    Landmark(
      name: "قلعة الكرك",
      image: "assets/images/castle.jpg", // استخدام الصورة المحلية
      shortDesc: "قلعة تاريخية من العصر الصليبي",
      description: "قلعة الكرك هي قلعة حصينة تقع في مدينة الكرك جنوب الأردن. بناها الصليبيون في القرن الثاني عشر الميلادي وكانت من أهم القلاع الصليبية في بلاد الشام.",
      info: [
        "📅 تاريخ البناء: القرن 12 الميلادي",
        "🏗️ الطراز: معماري صليبي",
        "🎖️ الأهمية: موقع تاريخي وعسكري استراتيجي",
      ],
    ),
    Landmark(
      name: "البحر الميت",
      image: "assets/images/dead_sea.jpg", // استخدام الصورة المحلية
      shortDesc: "أخفض نقطة على سطح الأرض",
      description: "البحر الميت هو بحيرة ملحية مغلقة تقع في أخدود وادي الأردن. يعتبر أخفض نقطة على سطح الأرض ويشتهر بخصائصه العلاجية الفريدة وطينته الغنية بالمعادن.",
      info: [
        "📉 الارتفاع: -430 متر تحت سطح البحر",
        "💧 نسبة الملوحة: 34%",
        "💊 الفوائد: علاجية للأمراض الجلدية",
      ],
    ),
    Landmark(
      name: "وادي رم",
      image: "assets/images/wadi_rum.jpg", // استخدام الصورة المحلية
      shortDesc: "صحراء رملية ساحرة",
      description: "وادي رم هو واد صحراوي يقع جنوب الأردن، يُعرف أيضاً بوادي القمر نظراً لتشابه تضاريسه مع سطح القمر. أدرج على قائمة اليونسكو للتراث العالمي.",
      info: [
        "📍 المساحة: 720 كيلومتر مربع",
        "🎬 السينما: موقع تصوير أفلام عالمية",
        "🏛️ التراث: موقع تراث عالمي (اليونسكو)",
      ],
    ),
    Landmark(
      name: "البتراء",
      image: "assets/images/petra.jpg", // استخدام الصورة المحلية
      shortDesc: "المدينة الوردية المنحوتة في الصخر",
      description: "البتراء هي مدينة أثرية وتاريخية تقع في جنوب الأردن. اشتهرت بعمارتها المنحوتة في الصخر ونظام قنوات جر المياه القديمة. وهي إحدى عجائب الدنيا السبع.",
      info: [
        "🗓️ التأسيس: القرن 6 قبل الميلاد",
        "👥 الحضارة: الأنباط",
        "🏆 التكريم: إحدى عجائب الدنيا السبع الجديدة",
      ],
    ),
    Landmark(
      name: "العقبة والقرى التراثية",
      image: "assets/images/aqaba.jpg", // استخدام الصورة المحلية
      shortDesc: "جمال الطبيعة والتراث الأردني",
      description: "تجمع العقبة بين سحر البحر الأحمر وبين القرى التراثية المحيطة التي تحتفظ بطابعها المعماري التقليدي والتراث الثقافي الغني للأردن.",
      info: [
        "🏘️ الطراز: معماري تقليدي أردني",
        "🧱 المواد: حجر محلي وطين",
        "👨‍🌾 الحياة: تراث زراعي وثقافي أصيل",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
              ),
              child: Center(
                child: Text(
                  'المعالم السياحية الأردنية',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            // قائمة المعالم المحدثة بالصور المحلية
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(20),
                itemCount: landmarks.length,
                itemBuilder: (context, index) {
                  return LandmarkCard(landmark: landmarks[index]);
                },
              ),
            ),
            // زر الفيديو
            Padding(
              padding: EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => VideoScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF667eea),
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.play_circle_fill, size: 28),
                    SizedBox(width: 10),
                    Text('مشاهدة الفيديو', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LandmarkCard extends StatelessWidget {
  final Landmark landmark;
  const LandmarkCard({Key? key, required this.landmark}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LandmarkDetailScreen(landmark: landmark))),
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.asset( // تم التغيير من network إلى asset لتعمل الصور المحلية
                landmark.image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(landmark.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF667eea))),
                  Text(landmark.shortDesc, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// كود صفحة التفاصيل (نفس المنطق باستخدام Image.asset)
class LandmarkDetailScreen extends StatelessWidget {
  final Landmark landmark;
  const LandmarkDetailScreen({Key? key, required this.landmark}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(landmark.image, fit: BoxFit.cover), // استخدام asset
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(landmark.name, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF667eea))),
                  SizedBox(height: 15),
                  Text(landmark.description, style: TextStyle(fontSize: 16, height: 1.8)),
                  SizedBox(height: 20),
                  // كرت المعلومات الإضافية
                  ...landmark.info.map((info) => ListTile(
                    leading: Icon(Icons.info_outline, color: Color(0xFF667eea)),
                    title: Text(info),
                  )),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Center(child: Text("العودة للقائمة")),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}