import 'package:flutter/material.dart';

class ProjectItem {
  final IconData icon;
  final String title;
  final String category;
  final String description;
  final List<String> tags;

  const ProjectItem({
    required this.icon,
    required this.title,
    required this.category,
    required this.description,
    required this.tags,
  });
}
