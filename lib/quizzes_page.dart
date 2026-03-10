import 'package:flutter/material.dart';

class QuizzesPage extends StatelessWidget {
  const QuizzesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> quizzes = [
      {"title": "Math Quiz 1", "status": "Not Started"},
      {"title": "Science Quiz 1", "status": "Completed"},
      {"title": "History Quiz 1", "status": "Pending"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Quizzes"), backgroundColor: Colors.green.shade800),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: quizzes.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final quiz = quizzes[index];
          return ListTile(
            leading: const Icon(Icons.quiz),
            title: Text(quiz["title"]!),
            subtitle: Text("Status: ${quiz["status"]}"),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Submitting ${quiz['title']}...")),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
              child: const Text("Start"),
            ),
          );
        },
      ),
    );
  }
}
