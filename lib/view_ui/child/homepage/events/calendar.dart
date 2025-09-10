import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/view_ui/child/homepage/events/add_new_events.dart';
import 'package:life_arcs/view_ui/child/homepage/events/events.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final Map<DateTime, List<String>> _events = {
    DateTime(2025, 1, 15): ["Parents Meeting 3pm", "Pay Bill"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Padding(
              padding:  EdgeInsets.symmetric(
                horizontal: 16,
                 vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>EventsPage()));
                    },
                  ),
                  SizedBox(width: 8),
                   Text(
                    "Calendar",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),

       //calendar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                calendarStyle: const CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Color(0xFFF26F6B),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color:Color(0xFFE7EBF4),
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 16),

          //List
            Expanded(
              child: Container(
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
                child: Padding(
                  padding:  EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Events For ${_selectedDay != null ? "${_selectedDay!.day} ${_selectedDay!.month} ${_selectedDay!.year}" : "Select a date"}",
                        style:  TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                       SizedBox(height: 12),

                      // Show events for selected day
                      if (_selectedDay != null &&
                          _events[_selectedDay] != null)
                        ..._events[_selectedDay]!.map(
                          (event) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: [
                                 CircleAvatar(
                                  radius: 8,
                                  backgroundColor: Color(0xFFF26F6B),
                                ),
                                 SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    event,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                         Text("No events for this day"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // 🔹 Floating Add Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: ConstColor.buttons,
        onPressed: () {
         Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNewEventPage()));
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
