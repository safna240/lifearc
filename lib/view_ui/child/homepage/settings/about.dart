import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/privacy_policy.dart';

class AboutLifeArcPage extends StatelessWidget {
  const AboutLifeArcPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About LifeArc"),
        backgroundColor:ConstColor.primary,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              "LifeArc",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
             SizedBox(height: 8),
             Text(
              "Version: 1.0.0", // ✅ Hardcoded version
              style: TextStyle(color: Colors.grey),
            ),
             SizedBox(height: 20),
         Text(
              "LifeArc is a family welfare and aid tracking application. "
              "It helps families manage members, track events, budgets, "
              "and stay connected securely.",
              style: TextStyle(fontSize: 16),
            ),
             SizedBox(height: 20),
             Text(
              "Developed by: Your Organization / Team Name",
              style: TextStyle(fontSize: 16),
            ),
             SizedBox(height: 30),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PrivacyPolicyPage()));
                },
                child: const Text("Privacy Policy"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
