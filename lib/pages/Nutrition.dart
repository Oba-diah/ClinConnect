// ignore: file_names
// ignore: file_names
// ignore: file_names
// ignore_for_file: duplicate_ignore, file_names

import 'package:flutter/material.dart';

class Nutrition extends StatefulWidget {
  const Nutrition({super.key});

  @override
  State<Nutrition> createState() => _NutritionState();
}

class _NutritionState extends State<Nutrition> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Welcome to the Nutrition Page'),
      ),
      
    );
  }
}