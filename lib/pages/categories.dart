import 'package:final_project/components/btn.dart';
import 'package:final_project/components/textfo.dart';
import 'package:final_project/pages/EducationResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../components/drw.dart';
import '../components/loading screen.dart';

class UserRequest extends StatelessWidget {
    late String email1;
    UserRequest( this.email1 );

    TextEditingController request = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.black,
            centerTitle: true,
            title: Text("Generative Ai",
              style: TextStyle(fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.white), ),
          ),
          drawer: Drw(email: email1,),
       body: SingleChildScrollView(
         child: Padding(
           padding: const EdgeInsets.all(10.0),
           child: Column(
             
             children: [
               Text("Write your prompt that contains the education track you want to learn "
                   "feel free to write you prompt in detail ",
               style: TextStyle(fontWeight: FontWeight.bold,
               fontSize: 30),
               ),
               Padding(
                 padding: const EdgeInsets.all(10.0),
                 child: Textfo(label: "Write Your Request", icon: Icon(Icons.east), t1: request),
               ),
               Btn(txt: "Submit", onPressed: () async {

                 Navigator.push(context, MaterialPageRoute(builder: (context)=>
                     LoadingScreen()));
    final model = GenerativeModel(
    model: 'gemini-1.5-flash-latest',
    apiKey:
    "AIzaSyA8NzGmQst61096N4e7lfVfVaaGyxirwag",
    );

    final prompt = "the user's prompt in the "
        "request.text controller will be about "
        "education track, provide him with all information "
        "about this track in detail and it's roadmap "
        "${request.text}";

    final content = [Content.text(prompt)];
    final response =
    await model.generateContent(content);

    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context);
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => Educationresponse(
    text: response.text!, email: email1,
    ),
    ),
    );
    });

  },
               ),
               Padding(
                 padding: const EdgeInsets.all(5.0),
                 child: Image.asset("assets/img/Bulb-Learning-Transparent.png"),
               ),
             ],
           ),
         ),
       ),
        )
    );
  }
}
