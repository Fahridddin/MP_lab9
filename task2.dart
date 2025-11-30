import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;

  const CustomTitle({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Stateless Widget')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CustomTitle(text: 'Hello, Flutter!', color: Colors.blue),
            SizedBox(height: 20),
            CustomTitle(text: 'Reusable Widget', color: Colors.red),
          ],
        ),
      ),
    );
  }
}