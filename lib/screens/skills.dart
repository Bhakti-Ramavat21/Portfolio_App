import 'package:flutter/material.dart';
import '../widgets/skill_card.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("My Skills"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: const [

          Text(
            "Technical Skills",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 15),

          SkillCard(
            skill: "C++",
            rating: "★★★★★",
            icon: Icons.computer,
          ),

          SkillCard(
            skill: "Python",
            rating: "★★★★★",
            icon: Icons.memory,
          ),

          SkillCard(
            skill: "Flutter",
            rating: "★★★☆☆",
            icon: Icons.phone_android,
          ),

          SkillCard(
            skill: "Dart",
            rating: "★★★★☆",
            icon: Icons.code,
          ),

          SkillCard(
            skill: "Machine Learning",
            rating: "★★★★☆",
            icon: Icons.psychology,
          ),

          SkillCard(
            skill: "Artificial Intelligence",
            rating: "★★★★☆",
            icon: Icons.smart_toy,
          ),

          SkillCard(
            skill: "Git & GitHub",
            rating: "★★★★☆",
            icon: Icons.storage,
          ),

          SizedBox(height: 25),

          Text(
            "Soft Skills",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 15),

          SkillCard(
            skill: "Communication",
            rating: "★★★★★",
            icon: Icons.record_voice_over,
          ),

          SkillCard(
            skill: "Leadership",
            rating: "★★★★☆",
            icon: Icons.groups,
          ),

          SkillCard(
            skill: "Problem Solving",
            rating: "★★★★☆",
            icon: Icons.lightbulb,
          ),

          SkillCard(
            skill: "Team Work",
            rating: "★★★★★",
            icon: Icons.handshake,
          ),
        ],
      ),
    );
  }
}