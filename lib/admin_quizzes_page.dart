import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminQuizzesPage extends StatefulWidget {
  const AdminQuizzesPage({super.key});

  @override
  State<AdminQuizzesPage> createState() => _AdminQuizzesPageState();
}

class _AdminQuizzesPageState extends State<AdminQuizzesPage> {
  final CollectionReference quizzesCollection =
  FirebaseFirestore.instance.collection("quizzes");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Quizzes"),
        backgroundColor: Colors.green.shade800,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: quizzesCollection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text("Error loading quizzes"));
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final quizzes = snapshot.data!.docs;
          if (quizzes.isEmpty) return const Center(child: Text("No quizzes added yet"));

          return ListView.builder(
            itemCount: quizzes.length,
            itemBuilder: (context, index) {
              final quiz = quizzes[index];
              final quizData = quiz.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(quizData['title'] ?? "No title"),
                  subtitle: Text("Questions: ${quizData['questions']?.length ?? 0}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _showAddEditQuizDialog(editQuiz: quiz),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await quizzesCollection.doc(quiz.id).delete();
                        },
                      ),
                    ],
                  ),
                  onTap: () {
                    _showManageQuestionsDialog(quiz.id, quizData['questions'] ?? []);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade700,
        child: const Icon(Icons.add),
        onPressed: () => _showAddEditQuizDialog(),
      ),
    );
  }

  // Add/Edit Quiz
  void _showAddEditQuizDialog({DocumentSnapshot? editQuiz}) {
    final titleController = TextEditingController(
        text: editQuiz != null ? (editQuiz.data() as Map<String, dynamic>)['title'] : "");
    final descriptionController = TextEditingController(
        text: editQuiz != null ? (editQuiz.data() as Map<String, dynamic>)['description'] : "");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(editQuiz != null ? "Edit Quiz" : "Add Quiz"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Quiz Title"),
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            ElevatedButton(
              onPressed: () async {
                final title = titleController.text.trim();
                final description = descriptionController.text.trim();

                if (title.isEmpty || description.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("All fields are required")));
                  return;
                }

                if (editQuiz != null) {
                  await quizzesCollection.doc(editQuiz.id).update({
                    "title": title,
                    "description": description,
                  });
                } else {
                  await quizzesCollection.add({
                    "title": title,
                    "description": description,
                    "questions": [], // empty list initially
                    "createdAt": DateTime.now(),
                  });
                }

                Navigator.pop(context);
              },
              child: Text(editQuiz != null ? "Save" : "Add"),
            ),
          ],
        );
      },
    );
  }

  // Manage Questions for a quiz
  void _showManageQuestionsDialog(String quizId, List<dynamic> questions) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Manage Questions"),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: questions.length + 1,
                  itemBuilder: (context, index) {
                    if (index == questions.length) {
                      // Add new question row
                      return ElevatedButton(
                        onPressed: () {
                          setStateDialog(() {
                            questions.add({
                              "number": questions.length + 1,
                              "question": "",
                              "answer": "",
                            });
                          });
                        },
                        child: const Text("Add New Question"),
                      );
                    }

                    final question = questions[index];
                    final questionController =
                    TextEditingController(text: question['question']);
                    final answerController = TextEditingController(text: question['answer']);

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        title: TextField(
                          controller: questionController,
                          decoration: InputDecoration(
                              labelText: "Q${question['number']} - Question"),
                          onChanged: (val) => question['question'] = val,
                        ),
                        subtitle: TextField(
                          controller: answerController,
                          decoration: InputDecoration(labelText: "Answer"),
                          onChanged: (val) => question['answer'] = val,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setStateDialog(() {
                              questions.removeAt(index);
                              // re-number questions
                              for (int i = 0; i < questions.length; i++) {
                                questions[i]['number'] = i + 1;
                              }
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                ElevatedButton(
                  onPressed: () async {
                    await quizzesCollection.doc(quizId).update({
                      "questions": questions,
                    });
                    Navigator.pop(context);
                  },
                  child: const Text("Save Questions"),
                )
              ],
            );
          },
        );
      },
    );
  }
}
