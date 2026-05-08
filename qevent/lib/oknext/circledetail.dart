import 'package:flutter/material.dart';

class circle extends StatefulWidget {
  const circle({super.key});

  @override
  State<circle> createState() => _circleState();
}

class _circleState extends State<circle> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Waiting for Ui from alsifana",
          style: TextStyle(fontSize: 100),
        ),
      ),
    );
  }
}
