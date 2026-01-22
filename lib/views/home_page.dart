import 'package:flutter/material.dart';

/// Placeholder home page (not used with current routing setup)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Knowledge Base'),
      ),
      body: const Center(
        child: Text('Home Page'),
      ),
    );
  }
}
