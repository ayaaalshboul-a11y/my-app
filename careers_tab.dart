import 'package:flutter/material.dart';

class CareersTab extends StatefulWidget {
  const CareersTab({Key? key}) : super(key: key);

  @override
  State<CareersTab> createState() => _CareersTabState();
}

class _CareersTabState extends State<CareersTab> {

  int selectedRating = 0;

  Widget buildStar(int index) {
    return IconButton(
      icon: Icon(
        index <= selectedRating ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: 40,
      ),
      onPressed: () {
        setState(() {
          selectedRating = index;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تقييم المعلم السياحي"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "قيم تجربتك من 5 نجوم ⭐",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) => buildStar(index + 1)),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("تم حفظ التقييم: $selectedRating نجوم"),
                  ),
                );
              },
              child: const Text("حفظ التقييم"),
            ),
          ],
        ),
      ),
    );
  }
}