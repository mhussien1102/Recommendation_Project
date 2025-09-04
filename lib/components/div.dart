import 'package:flutter/material.dart';

class Div extends StatelessWidget {
  const Div({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Colors.black,
      indent: 30,
      endIndent: 30,
    );
  }
}
