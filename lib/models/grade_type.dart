import 'package:flutter/material.dart';

enum GradeType {
  exam,
  quiz,
  homework,
  project,
}

extension GradeTypeExtension on GradeType {
  String get gradeType {
    final name = this.name;
    return name[0].toUpperCase() + name.substring(1);
  }

  IconData get icon {
    switch (this) {
      case GradeType.exam:
        return Icons.description;
      case GradeType.quiz:
        return Icons.quiz;
      case GradeType.homework:
        return Icons.book;
      case GradeType.project:
        return Icons.folder;
    }
  }
}