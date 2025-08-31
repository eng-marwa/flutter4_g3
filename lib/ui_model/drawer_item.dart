import 'package:flutter/material.dart';

class DrawerItem {
  final int index;
  final String title;
  final IconData icon;
  final Widget route;

  DrawerItem({
    required this.index,
    required this.title,
    required this.icon,
    required this.route,
  });
}
