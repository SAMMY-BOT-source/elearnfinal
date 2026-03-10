import 'package:elearnfinal/book_details_page.dart';
import 'package:flutter/material.dart';

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      {'name': 'Mathematics', 'icon': Icons.calculate},
      {'name': 'English', 'icon': Icons.menu_book},
      {'name': 'Science', 'icon': Icons.science},
      {'name': 'Geography', 'icon': Icons.public},
      {'name': 'History', 'icon': Icons.history_edu},
      {'name': 'Civics', 'icon': Icons.account_balance},
      {'name': 'Religious Ed', 'icon': Icons.church},
      {'name': 'Literature', 'icon': Icons.book},
    ];

    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: const Text("Grade 12 Books"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailsPage(subjectName: subject['name'] as String),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(subject['icon'] as IconData, size: 48, color: Colors.green),
                  const SizedBox(height: 10),
                  Text(
                    subject['name'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
