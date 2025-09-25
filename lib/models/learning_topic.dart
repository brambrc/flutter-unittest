import 'package:flutter/material.dart';

class LearningTopic {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const LearningTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  static List<LearningTopic> getAllTopics() {
    return [
      const LearningTopic(
        id: 'testing',
        title: 'Testing Flutter',
        description: 'Unit & Widget Testing',
        icon: Icons.bug_report,
        color: Colors.green,
      ),
      const LearningTopic(
        id: 'validation',
        title: 'Validasi Input',
        description: 'Form Validation & Security',
        icon: Icons.check_circle,
        color: Colors.blue,
      ),
      const LearningTopic(
        id: 'error_handling',
        title: 'Error Handling',
        description: 'Try-Catch & Exception Handling',
        icon: Icons.error_outline,
        color: Colors.orange,
      ),
      const LearningTopic(
        id: 'debugging',
        title: 'Debugging Code',
        description: 'Debug Tools & Techniques',
        icon: Icons.settings,
        color: Colors.purple,
      ),
      const LearningTopic(
        id: 'optimization',
        title: 'Optimasi Performa',
        description: 'Lazy Loading & Performance',
        icon: Icons.speed,
        color: Colors.red,
      ),
      const LearningTopic(
        id: 'tasks',
        title: 'Tasks & Quiz',
        description: 'Practice & Assessment',
        icon: Icons.assignment,
        color: Colors.teal,
      ),
    ];
  }
}
