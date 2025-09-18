import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ActionButton(
      {super.key,
      required this.icon,
      required this.label,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(children: [
        Icon(icon, color: Colors.grey[400], size: 24),
        const SizedBox(height: 4),
        Text(label,
            style:  TextStyle(color: Colors.grey[400], fontSize: 12))
      ]),
    );
  }
}
