import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:life_arcs/features/view/auth/create_join.dart';
import 'package:life_arcs/features/view/auth/login.dart';
import 'package:life_arcs/features/view/splash/splash_screen.dart';
import 'package:life_arcs/firebase_options.dart';
import 'package:life_arcs/view_ui/child/bottom_navigator.dart';
import 'package:life_arcs/view_ui/child/homepage/home_page.dart';


Future <void> main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options:DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
      ),
      home:BottomNavigator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

