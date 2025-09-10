import 'package:flutter/material.dart';
import 'package:life_arcs/view_ui/child/homepage/budget/budget_manager.dart';
import 'package:life_arcs/view_ui/child/homepage/home_page.dart';
import 'package:life_arcs/view_ui/child/homepage/chat/messages.dart';

import 'package:life_arcs/view_ui/child/homepage/tasks/tasks.dart';
import 'package:life_arcs/view_ui/child/homepage/settings/settingsp.dart';

class BottomNavigator extends StatefulWidget {
  const BottomNavigator({super.key});

  @override
  State<BottomNavigator> createState() => _BottomNavigatorState();
}

class _BottomNavigatorState extends State<BottomNavigator> {

int currentIndex=0;

final List<Widget> pages=[
  HomePageParents(),
  BudgetTrackerScreen(),
  TaskPage(),
  MessagesPage(),
  ParentsSettings()
];

select(int index){
  setState(() {
    currentIndex=index;
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:IndexedStack(
        index: currentIndex,
        children: pages,
      ) ,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Color(0xFF958FD5),
        unselectedItemColor: Colors.grey,

       // type: BottomNavigationBarType.fixed,
        onTap: select,
         items: [BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
         BottomNavigationBarItem(icon: Icon(Icons.attach_money_outlined),label: 'Budget'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available_outlined),label: 'Tasks'),
         
          BottomNavigationBarItem(icon: Icon(Icons.message_rounded),label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded),label: 'Profile'),],),);

        
        
    
  }
}