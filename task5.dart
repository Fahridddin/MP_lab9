import 'package:flutter/material.dart';

class AnimatedBox extends StatefulWidget {
  const AnimatedBox({super.key});

  @override
  _AnimatedBoxState createState() => _AnimatedBoxState();
}

class _AnimatedBoxState extends State<AnimatedBox> {
  double _width = 200;
  double _height = 200;
  Color _color = Colors.blue;
  BorderRadiusGeometry _borderRadius = BorderRadius.circular(10);

  void _animateBox() {
    setState(() {
      _width = _width == 200 ? 300 : 200;
      _height = _height == 200 ? 300 : 200;
      _color = _color == Colors.blue ? Colors.green : Colors.blue;
      _borderRadius = _borderRadius == BorderRadius.circular(10)
          ? BorderRadius.circular(50)
          : BorderRadius.circular(10);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _animateBox,
      child: AnimatedContainer(
        duration: const Duration(seconds: 1),
        width: _width,
        height: _height,
        decoration: BoxDecoration(
          color: _color,
          borderRadius: _borderRadius,
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: AnimatedBox()));
}