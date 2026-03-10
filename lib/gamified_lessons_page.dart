import 'package:flutter/material.dart';

class GamifiedLessonsPage extends StatelessWidget {
  const GamifiedLessonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> lessons = [
      {"title": "Flutter Basics", "xp": 50},
      {"title": "State Management", "xp": 70},
      {"title": "Firebase Integration", "xp": 100},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Gamified Lessons"), backgroundColor: Colors.green.shade800),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: const Icon(Icons.auto_stories, color: Colors.orange),
              title: Text(lesson["title"]),
              subtitle: Text("XP: ${lesson["xp"]}"),
              trailing: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Completed ${lesson['title']}! XP earned: ${lesson['xp']}")),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
                child: const Text("Start"),
              ),
            ),
          );
        },
      ),
    );
  }
}
