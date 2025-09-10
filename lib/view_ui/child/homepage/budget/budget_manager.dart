import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/local_data.dart';
import 'package:life_arcs/view_ui/child/homepage/budget/add_new_budget.dart';

class BudgetTrackerScreen extends StatefulWidget {
  const BudgetTrackerScreen({super.key});

  @override
  State<BudgetTrackerScreen> createState() => _BudgetTrackerScreenState();
}

class _BudgetTrackerScreenState extends State<BudgetTrackerScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<WeekBudget> weekBudgets = [
    WeekBudget(
      week: 'Week 1',
      groceries: ['Milk', 'Eggs', 'Bread'],
      totalAmount: 120,
      date: DateTime(2025, 9, 1),
    ),
    WeekBudget(
      week: 'Week 2',
      groceries: ['Rice', 'Oil', 'Snacks'],
      totalAmount: 140,
      date: DateTime(2025, 9, 8),
    ),
    WeekBudget(
      week: 'Week 3',
      groceries: ['Tea', 'Sugar'],
      totalAmount: 100,
      date: DateTime(2025, 9, 15),
    ),
    WeekBudget(
      week: 'Week 4',
      groceries: ['Fruits', 'Vegetables'],
      totalAmount: 130,
      date: DateTime(2025, 9, 22),
    ),
    WeekBudget(
      week: 'Week 1',
      groceries: ['Coffee', 'Biscuits'],
      totalAmount: 150,
      date: DateTime(2025, 10, 1),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void showMonthlySummaryDialog() {
    Map<String, double> monthlyTotals = {};

    for (var week in weekBudgets) {
      String key =
          "${week.date.year}-${week.date.month.toString().padLeft(2, '0')}";
      monthlyTotals.update(key, (value) => value + week.totalAmount,
          ifAbsent: () => week.totalAmount);
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Monthly Budget Summary'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: monthlyTotals.entries.map((entry) {
              final yearMonth = DateTime(
                int.parse(entry.key.split('-')[0]),
                int.parse(entry.key.split('-')[1]),
              );
              final monthName =
                  "${getMonthName(yearMonth.month)} ${yearMonth.year}";
              return ListTile(
                title: Text(monthName),
                trailing: Text("Rs.${entry.value.toStringAsFixed(0)}"),
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  String getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConstColor.primary,
        title: Text('Budget Tracker'),
        actions: [
          IconButton(
            icon: Icon(Icons.calculate),
            onPressed: showMonthlySummaryDialog,
            tooltip: 'View Monthly Budget',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Completed'),
            Tab(text: 'Not completed'),
            Tab(text: 'Created'),
          ],
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            children: [
              buildBudgetList(filter: "Completed"),
              buildBudgetList(filter: "Not Completed"),
              buildBudgetList(filter: "Created"),
            ],
          ),
          // Button fixed at bottom right
          Positioned(
            bottom: 24,
            right: 24,
            child: ElevatedButton(
              onPressed:(){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>AddNewBudgetScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColor.buttons,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Icon(Icons.add,
              color: Colors.white,),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBudgetList({required String filter}) {
    List<WeekBudget> filteredBudgets = [];

    if (filter == "Completed") {
      filteredBudgets =
          weekBudgets.where((budget) => budget.isCompleted()).toList();
    } else if (filter == "Not Completed") {
      filteredBudgets =
          weekBudgets.where((budget) => !budget.isCompleted()).toList();
    } else {
      filteredBudgets = weekBudgets;
    }

    return ListView.builder(
      itemCount: filteredBudgets.length,
      itemBuilder: (context, index) {
        final budget = filteredBudgets[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ExpansionTile(
            title: Text(budget.week),
            subtitle: Text("Rs.${budget.totalAmount}"),
            trailing: Text(
              budget.isCompleted() ? "Completed" : "Not Completed",
              style: TextStyle(
                color: budget.isCompleted() ? Colors.green : Colors.red,
              ),
            ),
            children: [
              Column(
                children: [
                  ...List.generate(budget.groceries.length, (i) {
                    return CheckboxListTile(
                      title: Text(budget.groceries[i]),
                      value: budget.isCheckedList[i],
                      onChanged: (val) {
                        setState(() {
                          budget.isCheckedList[i] = val ?? false;
                        });
                      },
                    );
                  }),
                  const Divider(),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Amount: Rs.${budget.totalAmount}"),
                        Text(
                            "Status: ${budget.isCompleted() ? "Completed" : "Not Completed"}"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
