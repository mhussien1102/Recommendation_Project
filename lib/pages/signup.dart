import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/components/btn.dart';
import 'package:final_project/components/textfo.dart';

import 'package:final_project/pages/login.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Import the service

class Signup extends StatelessWidget {
  final formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  CollectionReference users = FirebaseFirestore.instance.collection('users');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Login()));
          },
        ),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Container(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Textfo(label: "Name", icon: Icon(Icons.person), t1: name),
                Textfo(
                    label: "Email",
                    icon: Icon(Icons.email_outlined),
                    t1: email),
                Textfo(
                    label: "password",
                    icon: Icon(Icons.lock_outline),
                    t1: password),
                Btn(
                    txt: "Sign UP",
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                          email: email.text,
                          password: password.text,
                        );
                        FirebaseAuth.instance.currentUser!
                            .sendEmailVerification();
                        users
                            .add({
                              'full_name': name.text,
                              'Email': email.text,
                              'Password': password.text
                            })
                            .then((value) => print("User Added"))
                            .catchError(
                                (error) => print("Failed to add user: $error"));
                        name.clear();
                        email.clear();
                        password.clear();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => Login()),
                          (Route<dynamic> route) => false,
                        );
                      }
                    }),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
