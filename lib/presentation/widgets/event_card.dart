import 'package:flutter/material.dart';
import '../../data/entities/event.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(event.imageUrl)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: event.title.isNotEmpty
          ? Center(
              child: Text(event.title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)))
          : null,
    );
  }
}
