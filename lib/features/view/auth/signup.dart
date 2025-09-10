import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/features/services/auth_services.dart';
import 'package:life_arcs/features/view/auth/login.dart';
import 'package:life_arcs/features/view/widgets/custom_textformf.dart';
import 'package:life_arcs/features/view/widgets/validator.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  final SignupService _signupService = SignupService();

  Future<void> _signup() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _signupService.signupUser(
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text,
      
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Signup successful! Please login.")),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>  LoginPage()),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 SizedBox(
                  height: 60
                  ),
                 Text(
                  'Create Account',
                  style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
               SizedBox(
                height: 5
                ),
                 Text(
                  'Create an account, it is free!',
                  style: TextStyle(
                    fontSize: 20,
                   color: Colors.black54
                   ),
                ),
                 SizedBox(
                  height: 18
                  ),

                Image.asset(images.logsig,
                 height: 340,
                 width: 336,
                 ),

                 SizedBox(
                  height: 24
                  ),

                // Full Name
                CustomTextFormField(
                  hintText: 'Full Name',
                 controller: nameController,
                
                ),

                 SizedBox(
                  height: 10
                  ),

                // Email
               CustomTextFormField(hintText: 'Email',
                controller: emailController,
                validator: emailValidator,
               
                ),
                
                 SizedBox(
                  height: 10
                  ),

                // Password
               CustomTextFormField(
                hintText: 'Password',
                controller: passwordController,
                validator: passwordValidator,

                ),

                SizedBox(
                  height: 30
                  ),

                // Signup Button


                InkWell(
                  child: Container(
                    width: 170,
                    height: 64,
                    decoration: BoxDecoration(
                        color: ConstColor.buttons,
                      borderRadius: BorderRadius.circular(24)
                    ), 
                    child: Center(
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
                 SizedBox(
                  height: 20
                  ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Text("Already have an account? "),
                     SizedBox(width: 5,),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginPage()),
                        );
                      },
                      child:  Text(
                        "Sign In",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                             color: Colors.black
                             ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide.none),
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 20
      )
    );
  }
}
