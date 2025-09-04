import 'package:flutter/material.dart';

class Btn extends StatelessWidget {
  late String txt;
  late VoidCallback onPressed;

  Btn({required this.txt, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: MaterialButton(
        minWidth: 150,
        height: 50,
        onPressed: onPressed,
        child: Text(
          txt,
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.w600, color: Colors.white),
        ),
        color: Color(0xff000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
