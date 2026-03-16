import 'package:flutter/material.dart';

enum Categories {
  vegetables,
  meat,
  fruit,
  dairy,
  carbs,
  sweets,
  spices,
  hygiene,
  convenience,
  other,
}

class Category {
  const Category(this.title, this.color, this.icon);
  final String title;
  final Color color;
  final IconData icon;
}
