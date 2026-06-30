import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget buildSection(String title, String content) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              content,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("About Me"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            buildSection(
              "Personal Background",
              "Hello! I'm Bhakti Ramavat, an aspiring Artificial Intelligence and Machine Learning Engineer majoring in Computer Engineering with a knack for Python"
              "and C++ programming.I enjoy building modern mobile applications and solving real-world problems using technology."
              "Passionate and eager to contribute to impactful projects that enhance real world problems."
            ),

            buildSection(
              "Education",
              "Bachelor of Technology (B.Tech)\nComputer Science & Engineering\nExpected Graduation: 2028",
            ),

            buildSection(
              "Career Objective",
              "To become a skilled Flutter Developer and AI Engineer while contributing to innovative projects that create a positive impact.",
            ),

            buildSection(
              "Interests",
              "• Flutter Development\n"
              "• Artificial Intelligence\n"
              "• Machine Learning\n"
              "• Computer Vision\n"
              "• UI/UX Design\n"
              "• Open Source Projects",
            ),

            buildSection(
              "Hobbies",
              "• Listening to Music\n"
              "• Singing\n"
              "• Arts and Painting\n"
              "• Yoga\n"
              "• Travelling\n",
            ),

          ],
        ),
      ),
    );
  }
}