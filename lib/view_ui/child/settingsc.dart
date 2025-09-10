import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class ParentsSettingsPage extends StatefulWidget {
  const ParentsSettingsPage({super.key});

  @override
  State<ParentsSettingsPage> createState() => _ParentsSettingsPageState();
}

class _ParentsSettingsPageState extends State<ParentsSettingsPage> {
  bool isLightTheme = false;
  bool contentRestrictions = true;
  bool screenTime = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ConstColor.primary,
      appBar: AppBar(
        title:  Text("Profile"),
        backgroundColor: Colors.purple.shade100,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage("assets/profile.jpg"),
                  ),
                   SizedBox(height: 10),
                  IconButton(
                    icon:  Icon(Icons.add_a_photo, color: Colors.purple),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
             SizedBox(height: 20),

            _sectionTitle("Account"),
            _listTile("Profile Information", Icons.person, () {}),

            _sectionTitle("App Preferences"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Theme:"),
                Row(
                  children: [
                    const Text("Light"),
                    Switch(
                      value: isLightTheme,
                      onChanged: (val) => setState(() => isLightTheme = val),
                    ),
                    const Text("Dark"),
                  ],
                )
              ],
            ),

            _sectionTitle("Parental Controls"),
            SwitchListTile(
              value: contentRestrictions,
              title: const Text("Content Restrictions"),
              onChanged: (val) => setState(() => contentRestrictions = val),
            ),
            SwitchListTile(
              value: screenTime,
              title: const Text("Screen Time"),
              onChanged: (val) => setState(() => screenTime = val),
            ),

            _sectionTitle("Support & About"),
            _listTile("Help & Support", Icons.help, () {}),
            _listTile("About LifeArc", Icons.info, () {}),

            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text("Logout", style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      );

  Widget _listTile(String title, IconData icon, VoidCallback onTap) => ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      );
}
