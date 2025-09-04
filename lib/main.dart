import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:final_project/pages/start.dart';

import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> initializeFirebase() async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase(); // Call your custom Firebase initialization function
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:
      ThemeData(
          appBarTheme: AppBarTheme(backgroundColor: Colors.black,
        titleTextStyle: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,
        color: Colors.white),
              iconTheme: IconThemeData(color: Colors.white)  )
      ),
      debugShowCheckedModeBanner: false,
      home: Start(),
    );
  }
}


