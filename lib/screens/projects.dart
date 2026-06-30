import 'package:flutter/material.dart';

import '../models/project.dart';
import '../widgets/project_card.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {

    List<Project> projects = [

      Project(
        title: "Food Delivery App",
        description:
        "A Flutter-based food delivery application with restaurant listings, cart functionality, menu pages, and responsive UI.",
        technology: "Flutter • Dart • Material UI",
      ),

      Project(
        title: "Tomato Disease Detection",
        description:
        "An AI-powered application that detects tomato leaf diseases using deep learning and image processing.",
        technology:
        "Scilab",
      ),

      Project(
        title: "Yoga Pose Detection",
        description:
        "An intelligent application that analyzes yoga poses in real-time and provides posture correction feedback.",
        technology:
        "Python • MediaPipe • OpenCV • Machine Learning • Artificial Intelligence",
      ),

      Project(
        title: "Smart Quiz Application",
        description:
        "A command-line based quiz application with score tracking, multiple categories, and timer functionality.",
        technology:
        "Flutter • Dart",
      ),

      
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("My Projects"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: projects.length,

        itemBuilder: (context, index) {

          return ProjectCard(
            title: projects[index].title,
            description: projects[index].description,
            technology: projects[index].technology,
          );
        },
      ),
    );
  }
}