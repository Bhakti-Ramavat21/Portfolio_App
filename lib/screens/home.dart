import 'package:flutter/material.dart';

import 'about.dart';
import 'skills.dart';
import 'projects.dart';
import 'contact.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget buildButton(
      BuildContext context,
      String title,
      IconData icon,
      Widget page,
      Color color,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
          },
          icon: Icon(icon),
          label: Text(
            title,
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("My Portfolio"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage("assets/profile.jpg"),
              ),

              const SizedBox(height: 20),

              const Text(
                "Bhakti Ramavat",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "AI & ML Enthusiast | Flutter Developer",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Passionate about creating beautiful AI-powered solutions and Flutter applications.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 40),

              buildButton(
                context,
                "About Me",
                Icons.person,
                const AboutPage(),
                Colors.indigo,
              ),

              buildButton(
                context,
                "Skills",
                Icons.code,
                const SkillsPage(),
                Colors.green,
              ),

              buildButton(
                context,
                "Projects",
                Icons.work,
                const ProjectsPage(),
                Colors.orange,
              ),

              buildButton(
                context,
                "Contact",
                Icons.phone,
                const ContactPage(),
                Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}