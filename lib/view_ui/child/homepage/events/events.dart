import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/view_ui/child/homepage/events/calendar.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Events",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  IconButton(
                    icon: const Icon(Icons.calendar_month, size: 28),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CalendarPage()));
                    },
                  ),
                ],
              ),
            ),

            
            Center(
              child:Image(image: AssetImage(images.event),height: 120,)
            ),

            const SizedBox(height: 16),

           //upcoming events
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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Upcoming Event",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Event List
                      _buildEventRow("15 Aug", "Pay Electricity Bill"),
                      const Divider(),
                      _buildEventRow("18 Aug", "Family Trip Poll End"),
                      const Divider(),
                      _buildEventRow("22 Aug", "School PTA Meeting"),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildEventRow(String date, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            date,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 12),
          const Text("-", style: TextStyle(fontSize: 14)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
