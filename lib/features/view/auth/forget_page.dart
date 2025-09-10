import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/features/services/forget.dart';
import 'package:life_arcs/features/view/auth/login.dart';

class ForgetPasswordPage extends StatelessWidget {
  ForgetPasswordPage({super.key});

  final TextEditingController emailController = TextEditingController();
  final AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Forgot Password",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: ConstColor.primary,
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => LoginPage()));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Mail Address Here',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF958FD5)),
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                "Enter the email address associated\nwith your account.",
                style: TextStyle(fontSize: 16, 
                color: Color(0xFF958FD5)),
                textAlign: TextAlign.center,
              ),


               SizedBox(height: 32),

               //email

              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Email",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none
                  ),
                ),
              ),

               SizedBox(height: 32),

               //send otp button
               
              SizedBox(
                 width: 188,
                    height: 68,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColor.buttons,
                   shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                   )
                  ),
                  onPressed: () {
                    authService.sendPasswordResetEmail(
                      emailController.text.trim(),
                      context,
                    );
                  },
                  child: const Text("Send OTP",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
