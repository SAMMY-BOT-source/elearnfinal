import 'package:flutter/material.dart';
import 'courses_page.dart';
import 'books_page.dart';
import 'tutorials_page.dart';
import 'grades_page.dart';

class GradeDashboardPage extends StatelessWidget {
  final String grade;
  const GradeDashboardPage({super.key, required this.grade});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grade $grade'),
        backgroundColor: Colors.green.shade800,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        mainAxisSpacing: 16.0,
        crossAxisSpacing: 16.0,
        children: [
          buildActionTile(context, "Courses", Icons.book, Colors.orange),
          buildActionTile(context, "Books", Icons.menu_book, Colors.blue),
          buildActionTile(context, "Tutorials", Icons.play_circle_fill, Colors.purple),
          buildActionTile(context, "Grades", Icons.grade, Colors.red),
        ],
      ),
    );
  }

  Widget buildActionTile(BuildContext context, String title, IconData icon, Color color) {
    return InkWell(
      onTap: () {
        if (title == "Courses") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CoursesPage()),
          );
        } else if (title == "Books") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const BooksPage()),
          );
        } else if (title == "Tutorials") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TutorialsPage()),
          );
        } else if (title == "Grades") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GradesPage()),
          );
        }
      },
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48.0, color: color),
            const SizedBox(height: 12.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
