import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _dueDateController = TextEditingController();
  final TextEditingController _pointsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConstColor.primary,
        title:  Text("Add Task",
         style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold
          )),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Text("Create New Task",
                style: TextStyle(fontSize: 18,
                 fontWeight: FontWeight.bold
                 )),
             SizedBox(
              height: 16
              ),

              //title

            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "Task Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
               
                ),
              ),
            ),

             SizedBox(
              height: 12
              ),

              //Due Date
              
            TextFormField(
              controller: _dueDateController,
              decoration:  InputDecoration(
                labelText: "Due Date",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                
                ),
              ),
            ),


             SizedBox(
              height: 12
              ),

              //ponts earned

            TextFormField(
              controller: _pointsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Points",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                 
                ),
              ),
            ),

             SizedBox(
              height: 20
              ),

              //buttons

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColor.buttons,
                padding:
                   EdgeInsets.symmetric(
                    horizontal: 20,
                     vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Save task logic here (e.g., send to backend or add to local list)
                Navigator.pop(context); // Close after saving
              },
              child: const Text("Save Task",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                     fontSize: 16
                     )),
            ),
          ],
        ),
      ),
    );
  }
}
