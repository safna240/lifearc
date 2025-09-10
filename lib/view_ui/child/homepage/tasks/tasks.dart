import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'add_task.dart'; // Import the Add Task Page

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> with TickerProviderStateMixin {

  // Change this based on user role
  final bool isParent = true; // false = kid, true = parent

  final List<Map<String, dynamic>> tasks = [
    {
      "title": "Brush Teeth",
      "due": "15 Aug 2025",
      "status": "Completed",
      "points": 5,
    },
    {
      "title": "Do Home Work",
      "due": "18 Aug 2025",
      "status": "InCompleted",
      "points": 10,
    },
  ];

  /// Toggle task completion with SnackBar reward
  void _toggleTaskCompletion(Map<String, dynamic> task, bool newValue) {
    setState(() {
      task["status"] = newValue ? "Completed" : "InCompleted";
    });

    if (newValue) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("🎉 Great job! You earned +${task["points"]} points."),
          backgroundColor: ConstColor.imppoints,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
          backgroundColor: ConstColor.primary,
        appBar: AppBar(
          backgroundColor: ConstColor.primary,
          elevation: 0,
          title:  Text("Task",
           style: TextStyle(
            color: Colors.black,
            fontSize: 32,
            fontWeight: FontWeight.bold
            )),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.deepPurple,
            unselectedLabelColor: Colors.black54,
            indicatorColor: Colors.deepPurple, // Thin underline only
            tabs: [
              Tab(text: "All Tasks"),
              Tab(text: "For Kids"),
            ],
          ),
        ),
        body: Container(
          width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  border: Border.all(
                    color: ConstColor.primary,
                    width: 2, 
                  ),
                ),
          child: Stack(
            children: [
              // Main content
              TabBarView(
                children: [
                  _buildTaskList(tasks), // All tasks (Completed + InCompleted)
                  _buildTaskList(
                    tasks
                        .where((task) => task["status"] == "InCompleted")
                        .toList(), // Only InCompleted for kids
                  ),
                ],
              ),
          
              // Show Add Task Button only for Parents
              if (isParent)
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColor.buttons,
                      padding:
                           EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon:  Icon(Icons.add, color: Colors.white),
                    label: const Text("Add Task",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddTaskPage(),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Task List Widget
  Widget _buildTaskList(List<Map<String, dynamic>> taskList) {
    if (taskList.isEmpty) {
      return const Center(child: Text("No tasks available"));
    }
    return ListView.builder(
      itemCount: taskList.length,
      padding: const EdgeInsets.all(8),
      itemBuilder: (context, index) {
        final task = taskList[index];
        bool isCompleted = task["status"] == "Completed";

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              _toggleTaskCompletion(task, !isCompleted);
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Task info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task["title"],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: isCompleted ? Colors.grey : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text("Due : ${task["due"]}"),
                        Text("Status : ${task["status"]}"),
                      ],
                    ),
                  ),

                  // Points + Checkbox
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "+${task["points"]}pts",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Checkbox(
                        value: isCompleted,
                        onChanged: (value) {
                          _toggleTaskCompletion(task, value!);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
