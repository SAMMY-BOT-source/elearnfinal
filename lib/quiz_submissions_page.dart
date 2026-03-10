import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class QuizSubmissionsPage extends StatelessWidget {
  const QuizSubmissionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Submissions'),
        backgroundColor: Colors.green.shade800,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('quiz_submissions').orderBy('submittedAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final submissions = snapshot.data!.docs;

          if (submissions.isEmpty) {
            return const Center(child: Text('No submissions yet.'));
          }

          return ListView.builder(
            itemCount: submissions.length,
            itemBuilder: (context, index) {
              final data = submissions[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text('${data['studentName']} (${data['studentId']})'),
                  subtitle: Text('Score: ${data['score']}/${data['totalQuestions']}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_red_eye),
                    onPressed: () {
                      _showAnswersDialog(context, data);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showAnswersDialog(BuildContext context, Map<String, dynamic> submission) {
    final answers = submission['answers'] as Map<String, dynamic>? ?? {};
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('${submission['studentName']}' "'s Answers"),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            children: answers.entries.map((e) => Text('Q${e.key}: ${e.value}')).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
