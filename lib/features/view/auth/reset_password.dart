import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/features/services/forget.dart';
import 'package:life_arcs/features/view/auth/email_verification.dart';


class ResetPasswordPage extends StatelessWidget {
  ResetPasswordPage({Key? key}) : super(key: key);

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final AuthService authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: const Text(
          "Reset Password",
          style: TextStyle(
            fontWeight: FontWeight.bold, 
          color: Colors.black,
          fontSize:20),
        ),
        centerTitle: true,
        backgroundColor: ConstColor.primary,
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => EmailVerification()));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
     body: SingleChildScrollView(
      child: Padding(padding: 
      EdgeInsets.all(24),
      child: Column(
        children: [
          SizedBox(
            height: 40,
          ),

          Text('Enter New Password',
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF958FD5)
            ),),
            SizedBox(
              height: 8,
            ),

            Text('Your new password must be different\nfrom previously used password ',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF958FD5)
            ),
            textAlign: TextAlign.center,),
            SizedBox(
              height: 32,
            ),

            //password new

            TextFormField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Password',
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8)
                )
              ),
            ),
            SizedBox(
              height: 20,
            ),

            //confirmpassword field
             TextFormField(
              controller: confirmController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Confirm Password',
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8)
                )
              ),
            ),

            SizedBox(
              height: 32,
            ),

            //button

              SizedBox(
                  width: 188,
                    height: 68,
                    child: ElevatedButton(onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColor.buttons,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                     child: Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                     )),
               )

        ],
      ),
      
      ),
     ),
    );
  }
}
