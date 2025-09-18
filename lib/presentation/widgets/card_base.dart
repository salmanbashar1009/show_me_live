import 'package:flutter/material.dart';

class CardBase extends StatelessWidget {
  final double height;
  final Widget child;

  const CardBase({super.key, required this.height, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: const EdgeInsets.only(bottom: 16),
      child: child,
    );
  }
}