import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class EditCategoryPage extends StatefulWidget {
  final int categoryId;

  const EditCategoryPage({super.key, required this.categoryId});

  @override
  State<EditCategoryPage> createState() => _EditCategoryPageState();
}

class _EditCategoryPageState extends State<EditCategoryPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Category'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('Edit category form for category ID: ${widget.categoryId}'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Handle update
                  Navigator.pop(context);
                },
                child: const Text('Update Category'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}