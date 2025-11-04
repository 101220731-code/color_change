import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const ColorChangerApp());
}

class ColorChangerApp extends StatelessWidget {
  const ColorChangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorChangerScreen(),
    );
  }
}
class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  Color _color = Colors.blue;
  int _r = 0, _g = 0, _b = 255;
  int _directionIndex = 0;

  // Gradient directions
  final List<List<Alignment>> _directions = [
    [Alignment.topCenter, Alignment.bottomCenter], // Vertical
    [Alignment.centerLeft, Alignment.centerRight], // Horizontal
    [Alignment.topLeft, Alignment.bottomRight], // Left-Right Diagonal
    [Alignment.topRight, Alignment.bottomLeft], // Right-Left Diagonal
  ];

  final List<String> _directionNames = [
    "Vertical",
    "Horizontal",
    "Left-Right",
    "Right-Left",
  ];

  void _changeColor() {
    final random = Random();
    setState(() {
      _r = random.nextInt(256);
      _g = random.nextInt(256);
      _b = random.nextInt(256);
      _color = Color.fromRGBO(_r, _g, _b, 1);
    });
  }

  void _changeDirection() {
    setState(() {
      _directionIndex = (_directionIndex + 1) % _directions.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: _directions[_directionIndex][0],
            end: _directions[_directionIndex][1],
            colors: [_color.withOpacity(0.6), _color],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "RGB: ($_r, $_g, $_b)",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Direction: ${_directionNames[_directionIndex]}",
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _changeColor,
                child: const Text("Change Color"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _changeDirection,
                child: const Text("Change Direction"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
