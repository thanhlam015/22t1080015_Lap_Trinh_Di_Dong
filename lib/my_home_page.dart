import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Home Page')),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Center(
              child: Text(
                "Hello World",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            ),
            Icon(Icons.heart_broken, color: Colors.red, size: 50),
            Text(
              "Goodbye World",
              style: TextStyle(color: Colors.blue, fontSize: 40),
            ),
          ],
        ),
      ),
    );
  }
}
