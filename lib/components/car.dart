import 'package:flutter/material.dart';

class CardItems extends StatelessWidget {
  late String imagePath;
  late double wid;
  late double len;
  late String txt;
  late double lenImg;
  late double widImg;

  late VoidCallback onPressed;
  CardItems(
      {required this.imagePath,
      required this.wid,
      required this.len,
      required this.txt,
      required this.lenImg,
      required this.widImg,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
      width: wid,
      height: len,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 5,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Image.asset(
                  imagePath,
                  height: lenImg,
                  width: widImg,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    txt,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xff000000),
                        ),
                        width: 250,
                        height: 50,
                        child: MaterialButton(
                          onPressed: onPressed,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              txt,
                              maxLines: 1,
                              style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        )
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    ));
  }
}
