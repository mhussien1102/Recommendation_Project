import 'package:final_project/pages/GenerativeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/bloc/Q/qlogic.dart';
import 'package:final_project/bloc/Q/qstate.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../bloc/start/startState.dart';
import '../components/drw.dart';
import '../components/loading screen.dart';

class QuestionScreen extends StatelessWidget {
  late String email;

  List<String> answerGaming = List.filled(10, "");

  List<Map<String, String>> answers = [
    {
      "a": "A) Building or creating something ",
      "b": "B) Competing with others ",
      "c": "C) Exploring new places ",
      "d": "D) Relaxing with a good book or movie "
    },
    {
      "a": "A) To tell a story ",
      "b": "B) To be the best ",
      "c": "C) Interact with others ",
      "d": "D) To unwind and relax "
    },
    {
      "a": "A) Look for creative solutions",
      "b": "B) Face them head-on ",
      "c": "C) Work together with others ",
      "d": "D)Avoid stressful situations "
    },
    {
      "a": "A) Alone, to focus on my tasks ",
      "b": "B) With friends, to compete or cooperate ",
      "c": "C) I prefer a mix of both ",
      "d": "D) It doesn’t matter as long as I’m having fun "
    },
    {
      "a": "A) Building, sandbox, or role-playing ",
      "b": "B) Fast-paced action, shooters ",
      "c": "C) Multiplayer, online co-op ",
      "d": "D) Relaxing, puzzle, or casual games "
    },
    {
      "a": "A) I prefer to work on my own projects ",
      "b": "B) I enjoy competing with others ",
      "c": "C) I love working with or helping others ",
      "d": "D)  I prefer minimal interaction "
    },
    {
      "a": "A) Creating and customizing my own world ",
      "b": "B) Defeating my opponents ",
      "c": "C) Playing with friends or a community ",
      "d": "D) Playing a relaxing game at my own pace "
    },
    {
      "a": "A) Slow and thoughtful ",
      "b": "B) Fast and intense ",
      "c": "C) Medium, with bursts of intensity ",
      "d": "D) Calm and relaxing "
    },
    {
      "a": "A) Creatively or outside the box ",
      "b": "B) Strategically, using tactics ",
      "c": "C) By working together with others",
      "d": "D)  I avoid problems if I can "
    },
    {
      "a": "A) Creative and open-ended ",
      "b": "B) Competitive and fast-paced ",
      "c": "C) Social and cooperative ",
      "d": "D) Calm and stress-free "
    },
  ];

  List<String> questions = [
    "1-How do you prefer to spend your free time?",
    "2-When playing games, what’s your goal?",
    "3-How do you handle challenges in games?",
    "4-Do you prefer playing alone or with friends?",
    "5-What type of games do you usually enjoy?",
    "6-How do you feel about working with others in games?",
    "7-Which of these gaming experiences sounds most enjoyable?",
    "8-What pace of gameplay do you prefer?",
    "9-How do you like to approach in-game problems?",
    "10-What type of in-game environment do you enjoy?",
  ];

  QuestionScreen({required this.email});

  QuestionLogic cubit = QuestionLogic();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cubit,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          centerTitle: true,
          title: Text(
            "Personality Test",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30,color: Colors.white),
          ),
        ),
        drawer: Drw(email: email),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: BlocConsumer<QuestionLogic, QuestionState>(
              listener: (context, state) {
                if (state is Qinsert) {}
              },
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: Colors.black, indent: 30, endIndent: 30),
                    // Display the current question based on the index
                    Text(
                      questions[cubit.currentIndex],
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                    SizedBox(height: 10),
                    // First radio button for option "a"
                    Row(
                      children: [
                        Radio(
                          value: 1,
                          groupValue: cubit.selectedOption,
                          onChanged: (int? value) {
                            BlocProvider.of<QuestionLogic>(context)
                                .chooseradio(value!);
                          },
                        ),
                        SizedBox(width: 2),
                        Flexible(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              answers[cubit.currentIndex]["a"]!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Second radio button for option "b"
                    Row(
                      children: [
                        Radio(
                          value: 2,
                          groupValue: cubit.selectedOption,
                          onChanged: (int? value) {
                            BlocProvider.of<QuestionLogic>(context)
                                .chooseradio(value!);
                          },
                        ),
                        SizedBox(width: 2),
                        Flexible(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              answers[cubit.currentIndex]["b"]!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Third radio button for option "c"
                    Row(
                      children: [
                        Radio(
                          value: 3,
                          groupValue: cubit.selectedOption,
                          onChanged: (int? value) {
                            BlocProvider.of<QuestionLogic>(context)
                                .chooseradio(value!);
                          },
                        ),
                        SizedBox(width: 2),
                        Flexible(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              answers[cubit.currentIndex]["c"]!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Fourth radio button for option "d"
                    Row(
                      children: [
                        Radio(
                          value: 4,
                          groupValue: cubit.selectedOption,
                          onChanged: (int? value) {
                            BlocProvider.of<QuestionLogic>(context)
                                .chooseradio(value!);
                          },
                        ),
                        SizedBox(width: 2),
                        Flexible(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              answers[cubit.currentIndex]["d"]!,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 20),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(color: Colors.black, indent: 30, endIndent: 30),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Center(
                        child: MaterialButton(
                          color: Colors.black,
                          child: Text(
                            "Next",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 30,
                            ),
                          ),
                          onPressed: () async {
                            // Store selected answer when user clicks "Next"
                            print('Selected option: ${cubit.selectedOption}');
                            print('Current index: ${cubit.currentIndex}');

                            switch (cubit.selectedOption) {
                              case 1:
                                answerGaming[cubit.currentIndex] =
                                answers[cubit.currentIndex]["a"]!;
                                break;
                              case 2:
                                answerGaming[cubit.currentIndex] =
                                answers[cubit.currentIndex]["b"]!;
                                break;
                              case 3:
                                answerGaming[cubit.currentIndex] =
                                answers[cubit.currentIndex]["c"]!;
                                break;
                              case 4:
                                answerGaming[cubit.currentIndex] =
                                answers[cubit.currentIndex]["d"]!;
                                break;
                              default:
                              // Handle case where no option is selected
                                print("No option selected");
                                return; // Exit if no option is selected
                            }

                            print(
                                'Answer selected: ${answerGaming[cubit.currentIndex]}');

                            if (cubit.currentIndex < questions.length - 1) {
                              cubit.nextQuestion();
                            } else {
                              // Submit answers after the last question
                              cubit.nextQuestion();
                              for (int i = 0; i < answerGaming.length; i++) {
                                print(
                                    'Answer for question $i: ${answerGaming[i]}');
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'Questionnaire submitted successfully!')),
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>
                                  LoadingScreen()));

                              final model = GenerativeModel(
                                model: 'gemini-1.5-flash-latest',
                                apiKey:
                                "AIzaSyA8NzGmQst61096N4e7lfVfVaaGyxirwag",
                              );

                              final prompt =
                                  'Suggest list of games consists of 10 '
                                  'points and each game System Requirments'
                                  ' based on the user answers that is in the '
                                  '"answergaming" list : \n$answerGaming';
                              final content = [Content.text(prompt)];
                              final response =
                                  await model.generateContent(content);

                              Future.delayed(const Duration(seconds: 1), () {
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => GenerativeScreen(
                                      text: response.text!, email: email,
                                    ),
                                  ),
                                );
                              });
                            }
                          },
                        ),
                        
                      ),
                    ),
                    Image.asset("assets/img/download.png")
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
