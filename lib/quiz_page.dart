import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TakeQuizPage extends StatefulWidget {
  final String quizId;
  const TakeQuizPage({super.key, required this.quizId});

  @override
  State<TakeQuizPage> createState() => _TakeQuizPageState();
}

class _TakeQuizPageState extends State<TakeQuizPage> {
  List<Map<String, dynamic>> questions = [];
  Map<int, String> answers = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }

  Future<void> _loadQuiz() async {
    final quizDoc = await FirebaseFirestore.instance.collection('quizzes').doc(widget.quizId).get();
    final data = quizDoc.data()!;
    setState(() {
      questions = List<Map<String, dynamic>>.from(data['questions']);
      _isLoading = false;
    });
  }

  void _submitQuiz() async {
    int score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (answers[i] == questions[i]['answer']) score++;
    }

    final userId = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('quizzes')
        .doc(widget.quizId)
        .set({
      'score': score,
      'total': questions.length,
      'submittedAt': DateTime.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Quiz Submitted! Score: $score/${questions.length}")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: const Text("Take Quiz")),
      body: ListView.builder(
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final q = questions[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${index + 1}. ${q['question']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ...List<Widget>.from(q['options'].map((opt) => RadioListTile<String>(
                    title: Text(opt),
                    value: opt,
                    groupValue: answers[index],
                    onChanged: (val) => setState(() => answers[index] = val!),
                  )))
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(
          onPressed: _submitQuiz,
          style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          child: const Text("Submit Quiz"),
        ),
      ),
    );
  }
}
