import 'package:flutter/material.dart';

class BotProfile {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String systemPrompt;

  const BotProfile({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.systemPrompt,
  });
}
