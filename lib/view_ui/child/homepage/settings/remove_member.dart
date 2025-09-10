import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class RemoveMemberPage extends StatefulWidget {
  const RemoveMemberPage({super.key});

  @override
  State<RemoveMemberPage> createState() => _RemoveMemberPageState();
}

class _RemoveMemberPageState extends State<RemoveMemberPage> {
  // Dummy data for now
  List<Map<String, String>> members = [
    {"name": "John Doe", "relation": "Father"},
    {"name": "Sarah Doe", "relation": "Mother"},
    {"name": "Emma Doe", "relation": "Daughter"},
  ];

  void _removeMember(int index) {
    setState(() {
      members.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Member removed")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Remove Member"),
        backgroundColor: ConstColor.primary,
      ),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          final member = members[index];
          return ListTile(
            leading:  Icon(Icons.person, color: Colors.red),
            title: Text(member["name"]!),
            subtitle: Text(member["relation"]!),
            trailing: IconButton(
              icon:  Icon(Icons.delete, color: Colors.red),
              onPressed: () => _removeMember(index),
            ),
          );
        },
      ),
    );
  }
}
