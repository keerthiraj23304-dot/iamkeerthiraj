import 'package:flutter/widgets.dart';

class Skill {
  const Skill({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class Stat {
  const Stat(this.value, this.label);

  final String value;
  final String label;
}
