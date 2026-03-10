import 'package:flutter/material.dart';

class TutorialsPage extends StatelessWidget {
  const TutorialsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tutorials = [
      {"title": "Math Tutorials", "icon": Icons.play_circle_fill},
      {"title": "English Tutorials", "icon": Icons.play_circle_fill},
      {"title": "Science Tutorials", "icon": Icons.play_circle_fill},
      {"title": "Geography Tutorials", "icon": Icons.play_circle_fill},
      {"title": "History Tutorials", "icon": Icons.play_circle_fill},
      {"title": "Civics Tutorials", "icon": Icons.play_circle_fill},
      {"title": "RE Tutorials", "icon": Icons.play_circle_fill},
      {"title": "Literature Tutorials", "icon": Icons.play_circle_fill},
    ];

    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        title: const Text("Tutorial Videos"),
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tutorials.length,
        itemBuilder: (context, index) {
          final item = tutorials[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Icon(item['icon'] as IconData, size: 40, color: Colors.green),
              title: Text(item['title'] as String),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // You can later add video links or pages here
              },
            ),
          );
        },
      ),
    );
  }
}
