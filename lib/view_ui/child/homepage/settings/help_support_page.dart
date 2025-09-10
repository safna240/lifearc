import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Help & Support"),
        backgroundColor: ConstColor.primary,
      ),
      body: ListView(
        padding:  EdgeInsets.all(16),
        children: [
           Text(
            "How can we help you?",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
           SizedBox(height: 20),

          // FAQ Section
          ExpansionTile(
            leading: const Icon(Icons.question_answer, color: Colors.purple),
            title: const Text("Frequently Asked Questions"),
            children: const [
              ListTile(
                title: Text("How to add a family member?"),
                subtitle: Text("Go to Settings > Family Controls > Add Member."),
              ),
              ListTile(
                title: Text("How to change my profile picture?"),
                subtitle: Text("Tap on your avatar and select 'Add a Photo'."),
              ),
            ],
          ),
           SizedBox(height: 10),

          // Contact Section
          ListTile(
            leading: const Icon(Icons.email, color: Colors.purple),
            title: const Text("Contact via Email"),
            onTap: () {
              // TODO: implement email launcher
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.purple),
            title: const Text("Call Support"),
            onTap: () {
              // TODO: implement phone launcher
            },
          ),
        ],
      ),
    );
  }
}
