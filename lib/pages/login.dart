import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:final_project/components/btn.dart';
import 'package:final_project/components/textfo.dart';
import 'package:final_project/pages/home.dart';
import 'package:final_project/pages/signup.dart';

import '../components/loading screen.dart';

class Login extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Textfo(
                    label: "Email",
                    icon: Icon(Icons.email_outlined),
                    t1: email),
                Textfo(
                    label: "Password",
                    icon: Icon(Icons.lock_outline),
                    t1: password),
                Btn(
                  txt: "Login",
                  onPressed: () async {

                    if (formKey.currentState!.validate()) {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          LoadingScreen()));
                      try {
                        await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: email.text,
                          password: password.text,
                        );
                        if (await FirebaseAuth
                            .instance.currentUser!.emailVerified) {
                          await FirebaseAuth.instance.currentUser!.reload();
                         

                         
                          Navigator.pop(context);
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              Home(email: email.text)));
                          Future.delayed(const Duration(seconds: 3), () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Home(
                                      email: email.text,
                                    ),
                              ),
                            );
                          });




                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Your email isn't verified",
                              ),
                            ),
                          );
                        }
                      } on FirebaseAuthException catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "your password or the email is not correct"),
                          ),
                        );
                      }
                    }
                  },
                ),
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("if you don't have any account ?"),
                      SizedBox(
                        width: 15,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => Signup()));
                        },
                        child: Text(
                          "Sign up",
                          style: TextStyle(color: Colors.black45, fontSize: 25),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
