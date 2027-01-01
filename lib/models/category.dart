import 'package:material_ui/material_ui.dart';

enum Category {
  food('Food', Icons.restaurant, Color(0xFFE07A1F)),
  transport('Transport', Icons.directions_bus, Color(0xFF2F6FDB)),
  study('Study', Icons.menu_book, Color(0xFF7A4FBF)),
  other('Other', Icons.category, Color(0xFF5F6B6A));

  const Category(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}
