import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class EditGoalPage extends StatefulWidget {
  final int goalId;

  const EditGoalPage({super.key, required this.goalId});

  @override
  State<EditGoalPage> createState() => _EditGoalPageState();
}

class _EditGoalPageState extends State<EditGoalPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Goal'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('Edit goal form for goal ID: ${widget.goalId}'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Handle update
                  Navigator.pop(context);
                },
                child: const Text('Update Goal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}