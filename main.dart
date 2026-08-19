// Name: Parth Sahani
// Roll number: 150096724135
// Cohort: Elon Musk

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter Profile',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int likes = 0;

  void increaseLikes() {
    setState(() {
      likes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Flutter Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'My Profile',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person),
                SizedBox(width: 10),
                Text('Name: Parth Sahani'),
              ],
            ),
            const SizedBox(height: 10),
            const Text('Course: B.Tech CSE'),
            const SizedBox(height: 10),
            const Text('College: ITM Skills University'),
            const SizedBox(height: 20),
            Text(
              'Likes: $likes',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: increaseLikes,
              child: const Text('Like'),
            ),
          ],
        ),
      ),
    );
  }
}