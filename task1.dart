import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MyWidgetsApp()));
}

class MyWidgetsApp extends StatelessWidget {
  const MyWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Understanding Widgets')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Container(width: 50, height: 50, color: Colors.red),
                SizedBox(width: 10),
                Container(width: 50, height: 50, color: Colors.blue),
              ],
            ),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              children: const [
                Container(width: 50, height: 50, color: Colors.green),
                SizedBox(width: 10),
                Container(width: 50, height: 50, color: Colors.orange),
                SizedBox(width: 10),
                Container(width: 50, height: 50, color: Colors.purple),
              ],
            ),
          ],
        ),
      ),
    );
  }
}