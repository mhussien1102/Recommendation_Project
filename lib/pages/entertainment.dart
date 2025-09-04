import 'package:flutter/material.dart';
import 'package:final_project/components/car.dart';
import 'package:final_project/components/drw.dart';
import 'package:final_project/pages/fimsques.dart';

import 'package:final_project/pages/qscreen.dart';

class Entertainment extends StatelessWidget {
  late String email;
  Entertainment({required this.email});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      drawer: Drw(email: email),
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: EdgeInsets.all(5),
              child: Container(
                child: Row(
                  children: [
                    CardItems(
                        imagePath: "assets/img/movie-clipart-cine-19.png",
                        wid: 200,
                        len: 200,
                        txt: "Movies",
                        lenImg: 50,
                        widImg: 50,
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FilmScreen(
                                        email: email,
                                      )));
                        }),
                    CardItems(
                        imagePath: "assets/img/Video-Game-PNG-Image-File.png",
                        wid: 200,
                        len: 200,
                        txt: "Games",
                        lenImg: 50,
                        widImg: 50,
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => QuestionScreen(
                                        email: email,
                                      )));
                        })
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    ));
  }
}
