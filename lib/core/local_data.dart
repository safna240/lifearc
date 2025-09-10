import 'package:life_arcs/core/utils.dart';


  List<Map> onborbing=[
    {'image':images.onborbing1,
      'tittle':"Family-Friendly Organizer",
      'des': "Our app keeps families connected and organized. Parents can assign tasks and track rewards, while kids enjoy a fun, easy-to-use dashboard for their daily routines.",
},
    {'image':images.onborbing2,
      'tittle':"Fun & Motivating for Kids",
      'des':"Kids can complete tasks,join pools,share moments,and stay motivated with fun feautures like King of the Weak",},
    {'image':images.onborbing1,
      'tittle':"Stronger Family Bonds",
      'des':"Families turn chores and planning into fun,meaningful moments that bring them closer together",}
  ];


class WeekBudget {
  String week;
  List<String> groceries;
  List<bool> isCheckedList;
  double totalAmount;
  DateTime date;
  bool isExpanded;

  WeekBudget({
    required this.week,
    required this.groceries,
    required this.totalAmount,
    required this.date,
    this.isExpanded = false,
  }) : isCheckedList = List.generate(groceries.length, (index) => false);

  bool isCompleted() => isCheckedList.every((item) => item);
  bool isPartiallyCompleted() =>
      isCheckedList.any((item) => item) && !isCompleted();

  static fromJson(data) {}

  toJson() {}
}


