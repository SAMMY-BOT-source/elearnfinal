// lib/admin_page.dart
import 'package:flutter/material.dart';
import 'add_books_page.dart';
import 'manage_books_page.dart';
import 'add_quiz_page.dart';
import 'manage_quizzes_page.dart';
import 'quiz_submissions_page.dart';
import 'login_logs_page.dart';
import 'feedback_page.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> with SingleTickerProviderStateMixin {
  double _tapScale = 1.0;

  // Mock stats (would come from backend in real app)
  int totalStudents = 312;
  int totalBooks = 128;
  int totalUploads = 56;

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2,2))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 13, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _actionCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _tapScale = 0.96),
      onTapUp: (_) => setState(() => _tapScale = 1.0),
      onTapCancel: () => setState(() => _tapScale = 1.0),
      onTap: onTap,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        scale: _tapScale,
        child: Container(
          width: 150,
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [color.withOpacity(0.95), color.withOpacity(0.7)]),
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2,2))],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 36),
              const SizedBox(height: 8),
              Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildDrawerItems() {
    return [
      DrawerHeader(
        decoration: BoxDecoration(color: Colors.green.shade900),
        child: Row(
          children: [
            const CircleAvatar(radius: 30, backgroundColor: Colors.white, child: Icon(Icons.admin_panel_settings, color: Colors.green, size: 36)),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Admin", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text("admin@smartlearn.com", style: TextStyle(color: Colors.white70)),
              ],
            )
          ],
        ),
      ),
      ListTile(
        leading: Icon(Icons.dashboard, color: Colors.green.shade900),
        title: const Text("Dashboard"),
        onTap: () => Navigator.pop(context),
      ),
      ListTile(
        leading: Icon(Icons.book, color: Colors.green.shade900),
        title: const Text("Add Book"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddBooksPage())),
      ),
      ListTile(
        leading: Icon(Icons.menu_book, color: Colors.green.shade900),
        title: const Text("Manage Books"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageBooksPage())),
      ),
      ListTile(
        leading: Icon(Icons.quiz, color: Colors.green.shade900),
        title: const Text("Add Quiz"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddQuizPage())),
      ),
      ListTile(
        leading: Icon(Icons.edit, color: Colors.green.shade900),
        title: const Text("Manage Quizzes"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageQuizzesPage())),
      ),
      ListTile(
        leading: Icon(Icons.pending_actions, color: Colors.green.shade900),
        title: const Text("View Quiz Submissions"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizSubmissionsPage())),
      ),
      ListTile(
        leading: Icon(Icons.login, color: Colors.green.shade900),
        title: const Text("View Logins"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginLogsPage())),
      ),
      ListTile(
        leading: Icon(Icons.message, color: Colors.green.shade900),
        title: const Text("Messages & Feedback"),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedbackPage())),
      ),
      const Divider(),
      ListTile(
        leading: Icon(Icons.logout, color: Colors.red.shade700),
        title: const Text("Logout"),
        onTap: () {
          // perform logout logic or pop until login
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade700,
      drawer: Drawer(child: ListView(children: _buildDrawerItems())),
      appBar: AppBar(
        backgroundColor: Colors.green.shade900,
        title: const Text("Admin Dashboard"),
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top stats row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("Students", totalStudents.toString(), Icons.people, Colors.blue),
                _buildStatCard("Books", totalBooks.toString(), Icons.book, Colors.orange),
                _buildStatCard("Uploads", totalUploads.toString(), Icons.upload, Colors.purple),
              ],
            ),

            const SizedBox(height: 24),
            const Text("Quick Actions", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Action tiles horizontal list
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 4),
                children: [
                  _actionCard("Add Book", Icons.book, Colors.orange, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddBooksPage()));
                  }),
                  _actionCard("Manage Books", Icons.menu_book, Colors.blue, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageBooksPage()));
                  }),
                  _actionCard("Add Quiz", Icons.quiz, Colors.purple, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddQuizPage()));
                  }),
                  _actionCard("Manage Quizzes", Icons.edit, Colors.teal, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageQuizzesPage()));
                  }),
                  _actionCard("View Submissions", Icons.pending_actions, Colors.indigo, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const QuizSubmissionsPage()));
                  }),
                  _actionCard("View Logins", Icons.login, Colors.brown, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginLogsPage()));
                  }),
                  _actionCard("Messages", Icons.message, Colors.green.shade900, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const FeedbackPage()));
                  }),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // A simple "recent activity" mock list
            const Text("Recent Activity", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListView(
                  padding: const EdgeInsets.all(8),
                  children: const [
                    ListTile(leading: Icon(Icons.person), title: Text("Alice submitted Quiz 1"), subtitle: Text("2 minutes ago")),
                    ListTile(leading: Icon(Icons.book), title: Text("New book 'Maths 101' uploaded"), subtitle: Text("1 hour ago")),
                    ListTile(leading: Icon(Icons.login), title: Text("Bob logged in"), subtitle: Text("Yesterday")),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
