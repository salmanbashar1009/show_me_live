import 'package:flutter/material.dart';

class BottomNavItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final bool isSelected;
  final Function(int) onTap;

  const BottomNavItem({
    Key? key,
    required this.icon,
    required this.index,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Icon(
          icon,
          color: isSelected ? Colors.blue[600] : Colors.grey[400],
          size: 28,
        ),
      ),
    );
  }
}