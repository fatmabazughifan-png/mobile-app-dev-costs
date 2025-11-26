// ignore_for_file: file_names

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: firstController,
              decoration: InputDecoration(labelText: "Enter Text"),
            ),
            SizedBox(height: 20),
            TextField(
              controller: secondController,
              decoration: InputDecoration(labelText: "Result"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                secondController.text = firstController.text;
              },
              child: Text("Print to Second Field"),
            ),
          ],
        ),
      ),
    );
  }
}

