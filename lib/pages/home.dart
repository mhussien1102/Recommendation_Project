import 'package:final_project/pages/System%20Requirments.dart';
import 'package:flutter/material.dart';
import 'package:final_project/components/car.dart';
import 'package:final_project/components/drw.dart';
import 'package:final_project/pages/entertainment.dart';

import 'categories.dart';

class Home extends StatelessWidget {
  late String email;
  Home({required this.email});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
        drawer: Drw(email: email,),

        body: Padding(
          padding: const EdgeInsets.all(50.0),
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Container(
                      child: Row(
                        children: [
                          CardItems(
                              imagePath: "assets/img/game-icon-png-0.png",

                              wid: 200,
                              len: 200,
                              txt: "Entertainment",
                              lenImg: 50,
                              widImg: 50,
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Entertainment(
                                   email:  email
                                )));



                              }),


                        ],


                      ),

                    ),

                  ),
                  SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Container(
                      child: Row(
                        children: [
                          CardItems(
                              imagePath:  "assets/img/requirements.png",
                              wid: 200,
                              len: 200,
                              txt: "System Requirments",
                              lenImg: 50,
                              widImg: 50,
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SystemRequirments(
                                           email,
                                        )));
                              }),



                        ],


                      ),

                    ),

                  ),
                  SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Container(
                      child: Row(
                        children: [
                          CardItems(
                              imagePath: "assets/img/Bulb-Learning-Transparent.png",
                              wid: 200,
                              len: 200,
                              txt: "Education",
                              lenImg: 50,
                              widImg: 50,
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => UserRequest(
                                          email,
                                        )));
                              }),

                        ],


                      ),

                    ),

                  ),



                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
