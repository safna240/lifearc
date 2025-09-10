import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/view_ui/admin/create.dart';
import 'package:life_arcs/view_ui/admin/join.dart';

class Connection extends StatelessWidget {
  const Connection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
            ),

               Text(
              "Create or join your family group to stay connected.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 48,
                color: Colors.black54,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 23,),
            // Image
            Image.asset(
              images.connection,
              width: 340,
              height: 336,
              fit: BoxFit.contain,
            ),
            
             SizedBox(height: 24),
            
            // Create button
            _buildButton(
              text: "CREATE",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateFamilyPage(),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 20),
            
            // Join button
            _buildButton(
              text: "JOIN",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  JoinFamilyPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Reusable button widget
  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 170,
      height: 64,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: ConstColor.buttons,
          padding:  EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Text(
          text,
          style:  TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            
          ),
        ),
      ),
    );
  }
}
