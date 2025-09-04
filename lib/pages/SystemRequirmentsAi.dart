import 'package:flutter/material.dart';

import '../components/drw.dart';

class Systemrequirmentsai extends StatelessWidget {
  late String text;
  late String email;

  Systemrequirmentsai({required this.text, required this.email});

  @override
  Widget build(BuildContext context) {
    List<String> suggestions = text.split('\n\n');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('System Requirments',
          style: TextStyle(fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.white),),
        centerTitle: true,
      ),
      drawer: Drw(email: email),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: suggestions.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.blueGrey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blueGrey),
              ),
              child: Text(
                suggestions[index]
                    .trim(), // Trim to remove extra spaces/newlines
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            );
          },
        ),
      ),
    );
  }
}