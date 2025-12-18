import 'package:flutter/material.dart';
import 'dart:math';

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key, required String title});

  @override
  // ignore: library_private_types_in_public_api
  _ChangeColorAppState createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  // Danh sách các màu
  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.cyan,
  ];

  // Màu hiện tại
  Color currentColor = Colors.white;

  // Hàm đổi màu ngẫu nhiên
  void changeColor() {
    final random = Random();
    setState(() {
      currentColor = colors[random.nextInt(colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        title: const Text("Change Color App"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(221, 19, 199, 49),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: changeColor,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(221, 222, 124, 124),
            foregroundColor: const Color.fromARGB(255, 10, 3, 3),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          ),
          child: const Text(
            "Change",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
