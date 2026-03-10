import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'books_page.dart';
import 'courses_page.dart';
import 'tutorials_page.dart';
import 'grades_page.dart';
import 'notifications_page.dart';
import 'profile_page.dart';
import 'settings_page.dart';
import 'chat_page.dart';
import 'admin_message_page.dart';
import 'quizzes_page.dart';
import 'gamified_lessons_page.dart';
import 'login_page.dart'; 

class DashboardPage extends StatefulWidget {
  // Changed: userData is now required
  final Map<String, String> userData;

  const DashboardPage({super.key, required this.userData});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentBanner = 0;

  // Removed: initState and _fetchUserData are no longer needed

  final List<Map<String, String>> banners = [
    {"title": "New Lesson: Flutter Animations!", "subtitle": "Try it now!"},
    {"title": "Complete your daily quiz", "subtitle": "Earn XP points!"},
    {"title": "Message Admin", "subtitle": "Your feedback matters"},
  ];

  Widget _drawerTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }

  Widget _gridTile(String title, IconData icon, Color color, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Card(
        elevation: 4.0,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48.0, color: color),
            const SizedBox(height: 12.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade700,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.green.shade800),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40, color: Colors.green),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    // Changed: Use widget.userData
                    widget.userData['name'] ?? 'N/A',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _drawerTile(Icons.dashboard, "Dashboard", () => Navigator.pop(context)),
            _drawerTile(Icons.person, "Profile", () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      // Changed: Use widget.userData
                      builder: (_) => ProfilePage(userData: widget.userData)));
            }),
            _drawerTile(Icons.notifications, "Notifications", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const NotificationsPage()));
            }),
            _drawerTile(Icons.message, "Chat with Students", () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ChatPage()));
            }),
            _drawerTile(Icons.feedback, "Send Feedback / Message Admin", () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AdminMessagePage()));
            }),
            _drawerTile(Icons.quiz, "Quizzes", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const QuizzesPage()));
            }),
            _drawerTile(Icons.auto_stories, "Gamified Lessons", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const GamifiedLessonsPage()));
            }),
            _drawerTile(Icons.settings, "Settings", () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()));
            }),
            _drawerTile(Icons.logout, "Logout", () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false);
            }),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.green.shade900,
        title: const Text("SmartLearn", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const NotificationsPage())),
          ),
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            // Changed: Use widget.userData
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => ProfilePage(userData: widget.userData))),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.green.shade800,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Changed: Use widget.userData
                  Text("Welcome, ${widget.userData['name'] ?? 'Student'}",
                      style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("Ready to learn today?",
                      style: TextStyle(
                          color: Colors.green.shade100, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 120,
              child: PageView.builder(
                itemCount: banners.length,
                onPageChanged: (index) => setState(() => currentBanner = index),
                itemBuilder: (context, index) {
                  final banner = banners[index];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [Colors.orange.shade400, Colors.orange.shade200]),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(2, 2))
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(banner["title"]!,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        const SizedBox(height: 6),
                        Text(banner["subtitle"]!,
                            style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _gridTile("Courses", Icons.book, Colors.orange,
                        const CoursesPage()),
                    _gridTile("Books", Icons.menu_book, Colors.blue,
                        const BooksPage()),
                    _gridTile("Tutorials", Icons.play_circle_fill,
                        Colors.purple, const TutorialsPage()),
                    _gridTile(
                        "Grades", Icons.grade, Colors.red, const GradesPage()),
                    _gridTile(
                        "Quizzes", Icons.quiz, Colors.teal, const QuizzesPage()),
                    _gridTile("Gamified", Icons.auto_stories, Colors.green,
                        const GamifiedLessonsPage()),
                  ]),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
