import 'package:flutter/material.dart';

import '../models/task.dart';

/// S2: Type a title and pop a new Task back to Home.
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add · 67116004'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Task title',
            border: OutlineInputBorder(),
          ),
          textInputAction: TextInputAction.done,
          onSubmitted: (text) {
            final t = text.trim();
            if (t.isEmpty) return;

            Navigator.pop(context, Task(t));
          },
        ),
      ),
    );
  }
}
