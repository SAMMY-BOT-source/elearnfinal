import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminScoresPage extends StatelessWidget {
  const AdminScoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Scores"), backgroundColor: Colors.green.shade800),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final users = snapshot.data!.docs;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index].data() as Map<String, dynamic>;
              final uid = users[index].id;

              return ExpansionTile(
                title: Text(user['name'] ?? 'No Name'),
                subtitle: Text("Student ID: ${user['studentId'] ?? 'N/A'}"),
                children: [
                  StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(uid)
                        .collection('quizzes')
                        .snapshots(),
                    builder: (context, scoreSnapshot) {
                      if (!scoreSnapshot.hasData) return const CircularProgressIndicator();

                      final quizzes = scoreSnapshot.data!.docs;

                      return Column(
                        children: quizzes.map((q) {
                          final qData = q.data() as Map<String, dynamic>;
                          return ListTile(
                            title: Text("Quiz ID: ${q.id}"),
                            subtitle: Text("Score: ${qData['score']}/${qData['total']}"),
                          );
                        }).toList(),
                      );
                    },
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}
