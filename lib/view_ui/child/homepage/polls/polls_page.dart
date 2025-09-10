import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/view_ui/child/homepage/polls/new_poll.dart';

class PollPage extends StatefulWidget {
  @override
  _PollPageState createState() => _PollPageState();
}

class _PollPageState extends State<PollPage> {
  String selectedOption = '';
  List<String> options = ['Swimming', 'Zoo', 'Picnic'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Poll')),
        backgroundColor:ConstColor.primary
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 3,
              child: Padding(
                padding:  EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What Should We Do At The First Day?",
                      style: TextStyle(fontSize: 16,
                       fontWeight: FontWeight.bold),
                    ),
                    ...options.map((option) => RadioListTile(
                          title: Text(option),
                          value: option,
                          groupValue: selectedOption,
                          onChanged: (value) {
                            setState(() {
                              selectedOption = value.toString();
                            });
                          },
                        )),
                    LinearProgressIndicator(
                      value: 0.5,
                      color: ConstColor.imppoints,
                      backgroundColor: Colors.grey[300],
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ConstColor.buttons,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text("Vote"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>NewPollPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColor.buttons,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text("New Poll"),
            ),
          ],
        ),
      ),
    );
  }
}
