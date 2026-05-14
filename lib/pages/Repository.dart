// ignore: file_names
// ignore_for_file: duplicate_ignore, file_names

import 'package:flutter/material.dart';

class Repository extends StatefulWidget {
  const Repository({super.key});

  @override
  State<Repository> createState() => _RepositoryState();
}

class _RepositoryState extends State<Repository> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Welcome to the Repository Page'),
      ),
    );
  }
}