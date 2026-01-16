import 'package:flutter/material.dart';
import 'add_amc_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AMC Reminder')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddAMCScreen()),
          );
        },
      ),
      body: const Center(
        child: Text('Add AMC to get reminders'),
      ),
    );
  }
}
