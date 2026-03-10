import 'package:flutter/material.dart';

class BookDetailsPage extends StatelessWidget {
  final String subjectName;
  const BookDetailsPage({super.key, required this.subjectName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subjectName)),
      body: Center(
        child: Text('Details for $subjectName'),
      ),
    );
  }
}
