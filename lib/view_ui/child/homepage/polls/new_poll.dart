import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';

class NewPollPage extends StatefulWidget {
  @override
  _NewPollPageState createState() => _NewPollPageState();
}

class _NewPollPageState extends State<NewPollPage> {
  final TextEditingController _questionController = TextEditingController();
  List<String> options = ['Zoo', 'Swimming'];
  String duration = '1 day';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New Poll"),
        backgroundColor: Color(0xFF5A5063),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Poll Question", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            TextField(
              controller: _questionController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'What game should we play after dinner?',
              ),
            ),
            SizedBox(height: 16),
            Text("Options", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ...options.map((option) => Chip(
                  label: Text(option),
                  onDeleted: () {
                    setState(() {
                      options.remove(option);
                    });
                  },
                )),
            SizedBox(height: 16),
            Text("Duration", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            DropdownButton<String>(
              value: duration,
              isExpanded: true,
              items: ['1 day', '2 days', '1 week']
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  duration = value!;
                });
              },
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Save poll logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColor.buttons,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
