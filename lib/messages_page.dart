import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        backgroundColor: Colors.blueGrey,
      ),
      body: const Center(
        child: Text(
          'This is the Messages page.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
