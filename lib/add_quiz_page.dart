// add_quiz_page.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddQuizPage extends StatefulWidget {
  final String? quizId;
  final Map<String, dynamic>? existingData;
  const AddQuizPage({super.key, this.quizId, this.existingData});

  @override
  State<AddQuizPage> createState() => _AddQuizPageState();
}

class _AddQuizPageState extends State<AddQuizPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  // questions as list of maps: {number, question, options:[], answer}
  List<Map<String, dynamic>> _questions = [];

  // temp controllers for adding a question
  final _questionController = TextEditingController();
  final _optionController = TextEditingController();
  List<String> _tempOptions = [];
  String? _tempCorrect;

  final CollectionReference quizzesRef = FirebaseFirestore.instance.collection('quizzes');

  @override
  void initState() {
    super.initState();
    if (widget.existingData != null) {
      _titleController.text = (widget.existingData!['title'] ?? '') as String;
      _descriptionController.text = (widget.existingData!['description'] ?? '') as String;
      _questions = List<Map<String, dynamic>>.from(widget.existingData!['questions'] ?? []);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _questionController.dispose();
    _optionController.dispose();
    super.dispose();
  }

  void _addOption() {
    final txt = _optionController.text.trim();
    if (txt.isEmpty) return;
    setState(() {
      _tempOptions.add(txt);
      _optionController.clear();
    });
  }

  void _addQuestionToList() {
    final qText = _questionController.text.trim();
    if (qText.isEmpty || _tempOptions.length < 2 || _tempCorrect == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Provide question, at least 2 options and select correct answer')));
      return;
    }

    final number = _questions.length + 1;
    _questions.add({
      'number': number,
      'question': qText,
      'options': List<String>.from(_tempOptions),
      'answer': _tempCorrect,
    });

    // clear temp
    _questionController.clear();
    _optionController.clear();
    _tempOptions.clear();
    _tempCorrect = null;
    setState(() {});
  }

  void _removeQuestion(int index) {
    setState(() {
      _questions.removeAt(index);
      // renumber
      for (int i = 0; i < _questions.length; i++) _questions[i]['number'] = i + 1;
    });
  }

  Future<void> _saveQuiz() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter quiz title')));
      return;
    }

    if (_questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add at least one question')));
      return;
    }

    final payload = {
      'title': title,
      'description': description,
      'questions': _questions,
      'createdAt': DateTime.now(),
    };

    if (widget.quizId != null) {
      await quizzesRef.doc(widget.quizId).update(payload);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Quiz updated')));
    } else {
      await quizzesRef.add(payload);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Quiz created')));
      // clear after creation
      _titleController.clear();
      _descriptionController.clear();
      _questions.clear();
    }
    if (mounted) Navigator.pop(context);
  }

  Widget _buildQuestionCard(int idx, Map<String, dynamic> q) {
    final options = List<String>.from(q['options'] ?? []);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text('Q${q['number']}: ${q['question']}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: options.map((o) {
            final isCorrect = (q['answer'] == o);
            return Row(
              children: [
                Icon(isCorrect ? Icons.check_circle : Icons.circle, size: 14, color: isCorrect ? Colors.green : Colors.grey),
                const SizedBox(width: 6),
                Expanded(child: Text(o)),
              ],
            );
          }).toList(),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _removeQuestion(idx),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quizId != null ? 'Edit Quiz' : 'Add Quiz'),
        backgroundColor: Colors.green.shade800,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Quiz Title', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: _descriptionController, decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder())),
            const SizedBox(height: 12),

            // Add question area
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    TextField(controller: _questionController, decoration: const InputDecoration(labelText: 'Question', border: OutlineInputBorder())),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(controller: _optionController, decoration: const InputDecoration(labelText: 'Option', border: OutlineInputBorder())),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(onPressed: _addOption, child: const Text('Add Option'))
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (_tempOptions.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Options (tap to set correct):'),
                          Wrap(
                            spacing: 8,
                            children: _tempOptions.map((opt) {
                              final selected = (opt == _tempCorrect);
                              return ChoiceChip(
                                label: Text(opt),
                                selected: selected,
                                onSelected: (_) => setState(() => _tempCorrect = opt),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    const SizedBox(height: 8),
                    ElevatedButton(onPressed: _addQuestionToList, child: const Text('Add Question to Quiz'))
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            Expanded(
              child: _questions.isEmpty
                  ? const Center(child: Text('No questions yet'))
                  : ListView.builder(
                itemCount: _questions.length,
                itemBuilder: (context, idx) => _buildQuestionCard(idx, _questions[idx]),
              ),
            ),

            ElevatedButton(
              onPressed: _saveQuiz,
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50), backgroundColor: Colors.green.shade700),
              child: Text(widget.quizId != null ? 'Save Quiz' : 'Create Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
