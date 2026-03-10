import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentQuizPage extends StatefulWidget {
  final String studentId;
  final String studentName;
  final String quizId;

  const StudentQuizPage({
    super.key,
    required this.studentId,
    required this.studentName,
    required this.quizId,
  });

  @override
  State<StudentQuizPage> createState() => _StudentQuizPageState();
}

class _StudentQuizPageState extends State<StudentQuizPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> questions = [];
  Map<int, String> studentAnswers = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }

  Future<void> _loadQuiz() async {
    final doc = await _firestore.collection('quizzes').doc(widget.quizId).get();
    if (doc.exists) {
      final data = doc.data()!;
      setState(() {
        questions = List<Map<String, dynamic>>.from(data['questions'] ?? []);
        _isLoading = false;
      });
    }
  }

  Future<void> _submitQuiz() async {
    if (questions.isEmpty) return;

    int score = 0;

    for (var question in questions) {
      final number = question['number'] as int;
      final correctAnswer = (question['answer'] ?? '').toString().trim().toLowerCase();
      final studentAnswer = (studentAnswers[number] ?? '').trim().toLowerCase();

      if (studentAnswer == correctAnswer) score++;
    }

    // Save submission to Firestore
    await _firestore.collection('quiz_submissions').add({
      'quizId': widget.quizId,
      'studentId': widget.studentId,
      'studentName': widget.studentName,
      'answers': studentAnswers,
      'score': score,
      'totalQuestions': questions.length,
      'submittedAt': DateTime.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Quiz submitted! Score: $score/${questions.length}')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Quiz'),
        backgroundColor: Colors.green.shade800,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: questions.length + 1,
        itemBuilder: (context, index) {
          if (index == questions.length) {
            // Submit button at the end
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: _submitQuiz,
              child: const Text('Submit Quiz'),
            );
          }

          final question = questions[index];
          final number = question['number'] as int;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Q$number: ${question['question']}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Your Answer',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => studentAnswers[number] = val,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
