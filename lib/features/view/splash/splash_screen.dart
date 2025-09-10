import 'package:flutter/material.dart';
import 'package:life_arcs/core/utils.dart';
import '../auth/login.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Animation setup
    _controller =
        AnimationController(vsync: this,
         duration:  Duration(seconds: 2));
    _animation = CurvedAnimation(parent: _controller, 
    curve: Curves.easeIn);

    _controller.forward();

    // Navigate to Login 
    navigateToLogin();
  }

  Future<void> navigateToLogin() async {
    await Future.delayed( Duration(seconds: 3));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) =>  LoginPage()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _animation,
              child: Image.asset(
                images.logo,
                width: screenWidth * 0.3,
                fit: BoxFit.contain,
              ),
            ),
             SizedBox(
              height: 20
              ),
            FadeTransition(
              opacity: _animation,
              child:  Text(
                'Life Arc',
                style: TextStyle(
                  fontFamily: 'Times New Roman',
                  fontSize: 32,
                  color: Color(0xFF3650A6),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 30
              ),
            // Progress indicator
            FadeTransition(
              opacity: _animation,
              child: const CircularProgressIndicator(
                color: Color(0xFF3650A6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
