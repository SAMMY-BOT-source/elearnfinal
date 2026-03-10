import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddBooksPage extends StatefulWidget {
  const AddBooksPage({super.key});

  @override
  State<AddBooksPage> createState() => _AddBooksPageState();
}

class _AddBooksPageState extends State<AddBooksPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  bool _isEditing = false;
  String? _editingBookId;

  final CollectionReference booksCollection =
  FirebaseFirestore.instance.collection('books');

  Future<void> _addOrUpdateBook() async {
    final title = _titleController.text.trim();
    final author = _authorController.text.trim();

    if (title.isEmpty || author.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter title and author")),
      );
      return;
    }

    if (_isEditing && _editingBookId != null) {
      // Update book
      await booksCollection.doc(_editingBookId).update({
        'title': title,
        'author': author,
        'updatedAt': DateTime.now(),
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Book updated")));
    } else {
      // Add new book
      await booksCollection.add({
        'title': title,
        'author': author,
        'createdAt': DateTime.now(),
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Book added")));
    }

    _titleController.clear();
    _authorController.clear();
    setState(() {
      _isEditing = false;
      _editingBookId = null;
    });
  }

  void _editBook(String id, String title, String author) {
    _titleController.text = title;
    _authorController.text = author;
    setState(() {
      _isEditing = true;
      _editingBookId = id;
    });
  }

  void _deleteBook(String id) async {
    await booksCollection.doc(id).delete();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Book deleted")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Books"),
        backgroundColor: Colors.green.shade800,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Add/Edit Form
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Book Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: "Author",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addOrUpdateBook,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                minimumSize: const Size.fromHeight(50),
              ),
              child: Text(_isEditing ? "Update Book" : "Add Book"),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),

            // Display all books
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: booksCollection.orderBy('createdAt', descending: true).snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final books = snapshot.data!.docs;

                  if (books.isEmpty) {
                    return const Center(child: Text("No books added yet"));
                  }

                  return ListView.builder(
                    itemCount: books.length,
                    itemBuilder: (context, index) {
                      final book = books[index];
                      final data = book.data() as Map<String, dynamic>;

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          title: Text(data['title']),
                          subtitle: Text("Author: ${data['author']}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.orange),
                                onPressed: () =>
                                    _editBook(book.id, data['title'], data['author']),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _deleteBook(book.id),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}