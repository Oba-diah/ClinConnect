// ignore: duplicate_ignore
// ignore: duplicate_ignore, file_names
// ignore: file_names
// ignore_for_file: file_names

import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:cliniconnect_app/Pages/homepage.dart';

class Emergency extends StatefulWidget {
  const Emergency({super.key});

  @override
  State<Emergency> createState() => _EmergencyState();
}

class _EmergencyState extends State<Emergency> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency'),
      ),
      body: const Center(
        child: Text('Emergency content goes here'),
      ),
    );
  }
}