import 'package:flutter/material.dart';

class SkillCard extends StatelessWidget {
  final String skill;
  final String rating;
  final IconData icon;

  const SkillCard({
    super.key,
    required this.skill,
    required this.rating,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.indigo,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          skill,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(rating),
      ),
    );
  }
}