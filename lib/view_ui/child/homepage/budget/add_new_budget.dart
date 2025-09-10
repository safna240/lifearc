
import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/local_data.dart';
import 'package:life_arcs/view_ui/child/homepage/budget/budget_manager.dart';

class AddNewBudgetScreen extends StatefulWidget {
  const AddNewBudgetScreen({super.key});

  @override
  State<AddNewBudgetScreen> createState() => _AddNewBudgetScreenState();
}

class _AddNewBudgetScreenState extends State<AddNewBudgetScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController weekController = TextEditingController();
  final TextEditingController totalAmountController = TextEditingController();
  final List<TextEditingController> groceryControllers = [
    TextEditingController()
  ];

  void addGroceryField() {
    setState(() {
      groceryControllers.add(TextEditingController());
    });
  }

  void saveBudget() {
    if (_formKey.currentState!.validate()) {
      List<String> groceries =
          groceryControllers.map((c) => c.text.trim()).where((t) => t.isNotEmpty).toList();

      WeekBudget newBudget = WeekBudget(
        week: weekController.text.trim(),
        groceries: groceries,
        totalAmount: double.tryParse(totalAmountController.text.trim()) ?? 0,
        date: DateTime.now(),
      );

      Navigator.pop(context, newBudget); // send back to BudgetTrackerScreen
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConstColor.primary,
        elevation: 0,
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>BudgetTrackerScreen()));
        }, icon: Icon(Icons.arrow_back,color: Colors.black,)),

        title:  Text("Add New Budget",
        style: TextStyle(
           color: Colors.black,
           fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              //weak name

              TextFormField(
                controller: weekController,
                decoration:  InputDecoration(
                  hintText: "Week Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8)
                  ),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter week name" : null,
              ),
               SizedBox(height: 16),

               //total amount

              TextFormField(
                controller: totalAmountController,
                keyboardType: TextInputType.number,
              
                decoration:  InputDecoration(
                  hintText: "Total Amount (Rs.)",
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Enter total amount" : null,
              ),
               SizedBox(height: 16),
               Text("Groceries:"),
               SizedBox(height: 8),
              ...List.generate(groceryControllers.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: TextFormField(
                    controller: groceryControllers[index],
                    decoration: InputDecoration(
                      labelText: "Item ${index + 1}",
                      border: const OutlineInputBorder(),
                    ),
                  ),
                );
              }),
              TextButton.icon(
                onPressed: addGroceryField,
                icon:  Icon(Icons.add),
                label:  Text("Add Another Item"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveBudget,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColor.buttons
                ),
                child:  Text("Save Budget",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


