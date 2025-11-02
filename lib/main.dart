import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:todo/auth/signin.dart';
import 'package:todo/home.dart';
import 'package:todo/opening.dart';
import 'package:todo/auth/signup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  
  @override
  State<MyApp> createState() => _MyAppState();
}

  class _MyAppState extends State<MyApp> {
    
    @override
    void initState(){
    FirebaseAuth.instance
  .authStateChanges()
  .listen((User? user) {
    if (user == null) {
      print("=========== User is currently signed out!");
    } else {
      print("=========== User is signed in!");
    }
  });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo app',
      home: Opening() ,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color: Color(0xFF006D3D),
          titleTextStyle: TextStyle(color: Colors.white,fontSize: 20),
          iconTheme: IconThemeData(color: Colors.white,size: 20)
        )
      ),
      routes: {
        "signup": (context) => Signup(),
        "signin": (context) => SignIn(), 
        "home": (context) => Home(), 
      },
    );
   }
}
