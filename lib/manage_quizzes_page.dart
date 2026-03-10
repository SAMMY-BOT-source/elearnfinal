// lib/manage_quizzes_page.dart
import 'package:flutter/material.dart';
import 'add_quiz_page.dart';

class ManageQuizzesPage extends StatefulWidget {
  const ManageQuizzesPage({super.key});

  @override
  State<ManageQuizzesPage> createState() => _ManageQuizzesPageState();
}

class _ManageQuizzesPageState extends State<ManageQuizzesPage> {
  List<Map<String, String>> quizzes = [
    {"id": "q1", "title": "Math Quiz 1", "status": "Published"},
    {"id": "q2", "title": "Science Quiz A", "status": "Draft"},
  ];

  void _editQuiz(int index) {
    final titleCtrl = TextEditingController(text: quizzes[index]["title"]);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Quiz Title"),
        content: TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Title")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() => quizzes[index]["title"] = titleCtrl.text);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quiz updated (mock)")));
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  void _deleteQuiz(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Quiz"),
        content: const Text("Delete this quiz?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => quizzes.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quiz removed (mock)")));
            },
            child: const Text("Delete"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Quizzes"), backgroundColor: Colors.green.shade800),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Post New Quiz"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddQuizPage())),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: quizzes.length,
                itemBuilder: (context, index) {
                  final q = quizzes[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(q["title"]!),
                      subtitle: Text("Status: ${q["status"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit, color: Colors.orange), onPressed: () => _editQuiz(index)),
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteQuiz(index)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
