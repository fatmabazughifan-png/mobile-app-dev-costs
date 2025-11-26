// ignore_for_file: file_names

import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Account Page")),
      body: Center(
        child: Text("Account Information"),
      ),
    );
  }
}

