import 'package:flutter/material.dart';
import 'package:life_arcs/view_ui/child/homepage/chat/chat.dart';


class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> kids = [
    {"name": "Kid1", "unread": 2},
    {"name": "Kid2", "unread": 0},
    {"name": "Kid3", "unread": 0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Messages"),
        backgroundColor: Colors.deepPurple.shade100,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // List of Kids
          Expanded(
            child: ListView.builder(
              itemCount: kids.length,
              itemBuilder: (context, index) {
                final kid = kids[index];
                return Card(
                  color: Colors.deepPurple.shade50,
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(
                      kid["name"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: kid["unread"] > 0
                        ? Text("(${kid["unread"]} new)",
                            style: const TextStyle(color: Colors.deepPurple))
                        : null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatScreen(name: kid["name"]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
