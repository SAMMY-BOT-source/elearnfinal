import 'package:flutter/material.dart';

class GradesPage extends StatelessWidget {
  const GradesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final grades = {
      "Mathematics": 78,
      "English": 82,
      "Science": 75,
      "Geography": 69,
      "History": 90,
      "Civics": 84,
      "Religious Ed": 88,
      "Literature": 73,
    };

    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: const Text("Your Grades"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: grades.entries.map((entry) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.key,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Progress bar
                  LinearProgressIndicator(
                    value: entry.value / 100,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.green,
                    backgroundColor: Colors.green.shade100,
                  ),

                  const SizedBox(height: 10),
                  Text(
                    "Score: ${entry.value}%",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
