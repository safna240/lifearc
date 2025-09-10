import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:life_arcs/core/colors.dart';
import 'package:life_arcs/core/utils.dart';
import 'package:life_arcs/features/view/auth/forget_page.dart';
import 'package:life_arcs/features/view/auth/signup.dart';
import 'package:life_arcs/features/view/auth/create_join.dart';
import 'package:life_arcs/features/view/widgets/custom_textformf.dart';
import 'package:life_arcs/features/view/widgets/validator.dart';
import 'package:life_arcs/view_ui/child/homepage/home_page.dart'; 

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Firebase login


  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
    });

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
              email: emailController.text.trim(),
              password: passwordController.text.trim());

      if (userCredential.user != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Connection()),
        );
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Login failed')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() {
        });
      }
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.primary,
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 60,
              ),
               Text(
                'Hello!',
                style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              SizedBox(
                height: 5
                ),
               Text(
                'Sign in to your account',
                style: TextStyle(
                  fontSize: 20,
                   color: Colors.black54
                   ),
              ),
             SizedBox(
              height: 18
              ),
              Image.asset(
                images.logsig,
                height: 340,
                width: 336,
              ),
              SizedBox(
                height: 24
                ),
                  
              // Email
              CustomTextFormField(
                hintText: 'Email',
               controller: emailController,
               validator: emailValidator
                
              ),
               SizedBox(height: 15),
                  
              // Password
              CustomTextFormField(
                hintText: 'Password',
              controller: passwordController,
              validator: passwordValidator,
               
              ),
               SizedBox(
                height: 10
                ),
                  
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>  ForgetPasswordPage()));
                  },
                  child:  Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 20
                      ),
                  ),
                ),
              ),
               SizedBox(
                height: 20
                ),
                  
              // Login Button
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePageParents(),));
                },
                child: Container(
                  width: 170,
                  height: 64,
                  decoration: BoxDecoration(
                      color: ConstColor.buttons,
                    borderRadius: BorderRadius.circular(24)
                  ),
                  child:  Center(
                    child: Text(
                            'Login',
                            style: TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
              ),
              SizedBox(
                height: 20
                ),
                  
              // Signup Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text('Does not have an account?'),
                   SizedBox(
                    width: 5
                    ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SignupPage()),
                      );
                    },
                    child:  Text(
                      'SignUp',
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
