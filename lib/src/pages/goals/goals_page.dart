import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';
import 'package:fintrack/src/widgets/common/empty_state.dart';
import 'package:fintrack/src/constants/asset_constants.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Goals'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, '/add-goal');
            },
          ),
        ],
      ),
      body: EmptyState(
        icon: AssetConstants.emptyGoals,
        title: 'No Goals Yet',
        message: 'Start by creating your first savings goal',
        actionText: 'Create Goal',
        onAction: () {
          Navigator.pushNamed(context, '/add-goal');
        },
        imageAsset: '',
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-goal');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}