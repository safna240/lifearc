import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        backgroundColor: ConstColor.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Privacy Policy",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            Text(
              "LifeArc is committed to protecting your privacy. This Privacy Policy outlines how we collect, use, and safeguard your personal information when you use our app.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "1. Data We Collect",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- Personal Information (e.g., name, email, family role)\n"
              "- Media (photos, videos uploaded to Media Wall)\n"
              "- Event & Poll participation data\n"
              "- Device information (e.g., OS, IP address)\n"
              "- Usage logs and interaction history",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "2. How We Use Your Data",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- To personalize and improve the app experience\n"
              "- To enable event tracking, media sharing, and task management\n"
              "- To monitor app performance and user engagement\n"
              "- To send relevant notifications or updates",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "3. Data Sharing & Disclosure",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- We do not sell your personal data to third parties.\n"
              "- We may share data with trusted third-party services (e.g., Firebase) to provide functionality.\n"
              "- We may disclose data if required by law or legal process.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "4. Data Storage & Security",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- Your data is encrypted and securely stored on trusted cloud infrastructure.\n"
              "- Access is restricted to authorized personnel only.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "5. Your Rights",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- You can request to view, update, or delete your personal data.\n"
              "- You can opt-out of non-essential data collection or notifications.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "6. Children's Privacy",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "LifeArc does not knowingly collect personal data from children under 13 without parental consent. If you believe such data has been collected, please contact us immediately.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "7. Changes to This Policy",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "We may update this Privacy Policy from time to time. We encourage users to review this page periodically for any changes.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 24),

            Text(
              "8. Contact Us",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "If you have any questions about this Privacy Policy, please contact us at:\n\nsupport@lifearc.com",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
