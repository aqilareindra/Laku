import 'package:flutter/material.dart';

class ChallengePreview {
  const ChallengePreview({
    required this.title,
    required this.field,
    required this.level,
    required this.icon,
    this.locked = false,
  });

  final String title;
  final String field;
  final String level;
  final IconData icon;
  final bool locked;

  String get detail =>
      [field, level, locked ? 'Terkunci' : 'Tersedia'].join(' · ');
}
