import 'package:flutter/material.dart';

class Event {
  final String id;
  final String title;
  final String imageUrl;
  final Color backgroundColor;

  Event({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.backgroundColor,
  });
}