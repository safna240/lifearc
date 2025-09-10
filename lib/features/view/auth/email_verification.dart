import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/features/view/auth/forget_page.dart';
import 'package:pinput/pinput.dart';

class EmailVerification extends StatefulWidget {
  const EmailVerification({super.key});

  @override
  State<EmailVerification> createState() => _EmailVerificationState();
}

class _EmailVerificationState extends State<EmailVerification> {
  final otpcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Email Verification",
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
                  MaterialPageRoute(builder: (context) =>   ForgetPasswordPage()));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            SizedBox(
              height: 16,
            ),
            Text('Get Your Code',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF958FD5)
            ),),
            SizedBox(
              height: 8,
            ),
            Text('Please enter the 4 digit code that\nsend to your email address',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF958FD5)
            ),
            textAlign: TextAlign.center,),
            SizedBox(
              height: 32,
            ),

               //otp field

               Pinput(
                controller: otpcontroller,
                length: 4,
                showCursor: true,
                defaultPinTheme: PinTheme(
                  width: 60,
                  height: 60,
                  textStyle:TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                  ) ,
                  decoration: BoxDecoration(
                    color: ConstColor.containers,
                    borderRadius: BorderRadius.circular(8)
                  )
                ),
                focusedPinTheme: PinTheme(
                  width: 60,
                  height: 60,
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFD3D4EC),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xFF958FD5))
                  )
                ),
                onCompleted: (value) {
                  
                },
               ),

               SizedBox(
                height: 12,
               ),

               //Resend Text

               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('If you do not recieve code?',
                  style: TextStyle(
                    color: Color(0xFF958FD5)
                  ),),
                  TextButton(onPressed: (){}, 
                  child: Text(
                    'Resend',
                    style: TextStyle(
                      color: Color(0xFF958FD5),
                      fontWeight: FontWeight.bold
                    ),
                  ))
                ],
               ),

               SizedBox(
                height: 32,
               ),

               //verify button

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
                      'Verify',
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
    );
  }
}
