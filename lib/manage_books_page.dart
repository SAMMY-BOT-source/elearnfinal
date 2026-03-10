// lib/manage_books_page.dart
import 'package:flutter/material.dart';
import 'add_books_page.dart';

class ManageBooksPage extends StatefulWidget {
  const ManageBooksPage({super.key});

  @override
  State<ManageBooksPage> createState() => _ManageBooksPageState();
}

class _ManageBooksPageState extends State<ManageBooksPage> {
  // mock list of books
  List<Map<String, String>> books = [
    {"id": "1", "title": "Mathematics 101", "author": "Dr A"},
    {"id": "2", "title": "Physics Basics", "author": "Dr B"},
    {"id": "3", "title": "Chemistry Intro", "author": "Dr C"},
  ];

  void _editBook(int index) {
    final book = books[index];
    final titleCtrl = TextEditingController(text: book["title"]);
    final authorCtrl = TextEditingController(text: book["author"]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Book"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: authorCtrl, decoration: const InputDecoration(labelText: "Author")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                books[index]["title"] = titleCtrl.text;
                books[index]["author"] = authorCtrl.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Book updated (mock)")));
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  void _deleteBook(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Book"),
        content: const Text("Are you sure you want to delete this book?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => books.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Book deleted (mock)")));
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Books"),
        backgroundColor: Colors.green.shade800,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add New Book"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddBooksPage())),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final b = books[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(b["title"]!),
                      subtitle: Text("Author: ${b["author"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit, color: Colors.orange), onPressed: () => _editBook(index)),
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteBook(index)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
