import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key, required String title});

  @override
  // ignore: library_private_types_in_public_api
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;
  Color _numberColor = Colors.black;

  void _increase() {
    setState(() {
      _counter++;
      _numberColor = Colors.teal;
    });
  }

  void _decrease() {
    setState(() {
      _counter--;
      _numberColor = Colors.red;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _numberColor = Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Ứng dụng đếm số",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 182, 106, 14),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Giá trị hiện tại:",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),

          Text(
            '$_counter',
            style: TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.bold,
              color: _numberColor,
            ),
          ),
          const SizedBox(height: 50),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _decrease,
                icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                label: const Text(
                  "Giảm",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange, // đổi màu
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.loop, color: Colors.white),
                label: const Text(
                  "Đặt lại",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo, // đổi màu
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _increase,
                icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                label: const Text(
                  "Tăng",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal, // đổi màu
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
