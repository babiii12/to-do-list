import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My To-Dos')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/details/1'),
          child: const Text('Open details'),
        ),
      ),
    );
  }
}
