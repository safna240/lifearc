import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/about.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/add_member.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/help_support_page.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/profile_information.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/remove_member.dart';

class ParentsSettings extends StatefulWidget {
  const ParentsSettings({super.key});

  @override
  State<ParentsSettings> createState() => _ParentsSettingsPageState();
}

class _ParentsSettingsPageState extends State<ParentsSettings> {
  bool taskReminders = true;
  bool eventUpdates = true;
  bool budgetAlerts = false;
  bool isLightTheme = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Section
            // Profile Section
            Text(
              'Profile',
              style: const TextStyle(
                color: Colors.black,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage(images.img1),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.purple,
                      child: IconButton(
                        icon: const Icon(Icons.add_a_photo,
                            size: 18, color: Colors.white),
                        onPressed: () {
                          // TODO: open image picker
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Settings Container
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white, // ✅ white background
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("Account"),
                  _listTile("Profile Information", Icons.person, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ProfileInfoPage()),
                    );
                  }),
                  _sectionTitle("Family Controls"),
                  _listTile("Add Member", Icons.group_add, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddMemberPage()),
                    );
                  }),
                  _listTile("Remove Member", Icons.remove_circle, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RemoveMemberPage()),
                    );
                  }),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.purple.shade200),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Family Id: FAM-12345"),
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              child: const Text("Copy"),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text("Share Link"),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  _sectionTitle("Notification Preferences"),
                  _checkboxTile("Task Reminders", taskReminders,
                      (val) => setState(() => taskReminders = val)),
                  _checkboxTile("Event Updates", eventUpdates,
                      (val) => setState(() => eventUpdates = val)),
                  _checkboxTile("Budget Alerts", budgetAlerts,
                      (val) => setState(() => budgetAlerts = val)),
                  _sectionTitle("Privacy & Security"),
                  _listTile("Role Based Controls", Icons.security, () {}),
                  _sectionTitle("App Preferences"),
                  SwitchListTile(
                    value: isLightTheme,
                    title: const Text("Theme: Light"),
                    onChanged: (val) => setState(() => isLightTheme = val),
                  ),
                  _sectionTitle("Support & About"),
                  _listTile("Help & Support", Icons.help, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HelpSupportPage()),
                    );
                  }),
                  _listTile("About LifeArc", Icons.info, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AboutLifeArcPage()),
                    );
                  }),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Logout",
                      style: TextStyle(color: Colors.red),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      );

  Widget _listTile(String title, IconData icon, VoidCallback onTap) => ListTile(
        leading: Icon(icon, color: Colors.purple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      );

  Widget _checkboxTile(
    String title,
    bool value,
    Function(bool) onChanged,
  ) =>
      CheckboxListTile(
        value: value,
        title: Text(title),
        onChanged: (val) => onChanged(val ?? false),
      );
}
