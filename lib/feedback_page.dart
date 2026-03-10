import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  // Sample messages (replace with dynamic data from Firebase later)
  List<Map<String, dynamic>> messages = [
    {"id": 1, "from": "Alice", "text": "I can't open Quiz 1", "time": "2m ago", "read": false},
    {"id": 2, "from": "Bob", "text": "Please add more books on Physics", "time": "1h ago", "read": false},
    {"id": 3, "from": "Charlie", "text": "Great app!", "time": "Yesterday", "read": true},
  ];

  // Toggle read/unread
  void _toggleRead(int idx) {
    setState(() => messages[idx]["read"] = !(messages[idx]["read"] as bool));
  }

  // Reply to a message (mock for now)
  void _reply(int idx) {
    final msg = messages[idx];
    final replyCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Reply to ${msg['from']}"),
        content: TextField(
          controller: replyCtrl,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "Type reply...",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Reply sent (mock)")),
              );
            },
            child: const Text("Send"),
          ),
        ],
      ),
    );
  }

  // Delete a message
  void _deleteMsg(int idx) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete message"),
        content: const Text("Are you sure you want to delete this message?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() => messages.removeAt(idx));
              Navigator.pop(context);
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
        title: const Text("Messages & Feedback"),
        backgroundColor: Colors.green.shade800,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final m = messages[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(m["from"][0]),
              ),
              title: Text("${m["from"]} • ${m["time"]}"),
              subtitle: Text(m["text"]),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'read') _toggleRead(index);
                  if (value == 'reply') _reply(index);
                  if (value == 'delete') _deleteMsg(index);
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'read',
                    child: Text(m["read"] ? "Mark unread" : "Mark read"),
                  ),
                  const PopupMenuItem(value: 'reply', child: Text("Reply")),
                  const PopupMenuItem(value: 'delete', child: Text("Delete")),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
