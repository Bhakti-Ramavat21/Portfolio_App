import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  Widget contactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 15),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("Contact Me"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Center(
              child: CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage("assets/profile.jpg"),
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                "Bhakti Ramavat",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Center(
              child: Text(
                "AI & ML Enthusiast | Flutter Developer",
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 30),

            contactCard(
              icon: Icons.email,
              title: "Email",
              subtitle: "bhakti.ramavat@gmail.com",
              color: Colors.red,
            ),

            contactCard(
              icon: Icons.work,
              title: "LinkedIn",
              subtitle: "linkedin.com/in/bhaktiramavat",
              color: Colors.blue,
            ),

            contactCard(
              icon: Icons.code,
              title: "GitHub",
              subtitle: "github.com/Bhakti-Ramavat21",
              color: Colors.black,
            ),

          

            const Spacer(),

            const Center(
              child: Text(
                "Thank You for Visiting My Portfolio",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}