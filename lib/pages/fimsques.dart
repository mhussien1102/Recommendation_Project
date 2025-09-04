import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/bloc/films/flogic.dart';
import 'package:final_project/bloc/films/fstate.dart';
import '../components/drw.dart';

class FilmScreen extends StatelessWidget {
  final String email;

  final List<Map<String, dynamic>> questions = [
    {
      'question': "What's your favorite movie genre?",
      'options': [
        "Action & Adventure",
        "Comedy",
        "Drama",
        "Science Fiction",
        "Horror"
      ]
    },
    {
      'question': "Do you prefer action or drama?",
      'options': [
        "Definitely Action",
        "More Action than Drama",
        "Both Equally",
        "More Drama than Action",
        "Definitely Drama"
      ]
    },
    {
      'question': "Do you enjoy animated films?",
      'options': [
        "Love them!",
        "Yes, occasionally",
        "Neutral",
        "Not really",
        "I avoid them"
      ]
    },
    {
      'question': "Do you like science fiction?",
      'options': [
        "Big fan!",
        "Yes, sometimes",
        "Neutral",
        "Not really",
        "Not at all"
      ]
    },
    {
      'question': "Which do you prefer: old classics or new releases?",
      'options': [
        "Only classics",
        "Mostly classics",
        "Both equally",
        "Mostly new releases",
        "Only new releases"
      ]
    },
    {
      'question': "Do you watch movies alone or with friends?",
      'options': [
        "Always alone",
        "Mostly alone",
        "Both equally",
        "Mostly with friends",
        "Always with friends"
      ]
    },
    {
      'question': "Do you enjoy horror movies?",
      'options': [
        "Love them!",
        "Yes, sometimes",
        "Neutral",
        "Rarely",
        "I avoid them"
      ]
    },
    {
      'question': "Do you prefer comedies or thrillers?",
      'options': [
        "Only Comedies",
        "More Comedies than Thrillers",
        "Both Equally",
        "More Thrillers than Comedies",
        "Only Thrillers"
      ]
    },
    {
      'question': "Do you like documentaries?",
      'options': [
        "Love them!",
        "Yes, sometimes",
        "Neutral",
        "Rarely",
        "Not at all"
      ]
    },
    {
      'question': "Do you enjoy superhero movies?",
      'options': [
        "Love them!",
        "Yes, sometimes",
        "Neutral",
        "Getting tired of them",
        "Not a fan"
      ]
    },
  ];

  FilmScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => Filmlogic(),
        child: Builder(
          builder: (context) {
            final cubit = BlocProvider.of<Filmlogic>(context);

            return Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.black,
                centerTitle: true,
                iconTheme: const IconThemeData(color: Colors.white),
                title: const Text(
                  "Personality Test",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.white,
                  ),
                ),
              ),
              drawer: Drw(email: email),
              body: BlocBuilder<Filmlogic, Filmstate>(
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(
                              color: Colors.black, indent: 30, endIndent: 30),

                          /// ✅ Corrected: show only the "question" text
                          Text(
                            questions[cubit.currentIndex]['question'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 10),

                          /// ✅ Corrected: show the real options
                          ...List.generate(
                            questions[cubit.currentIndex]['options'].length,
                            (index) {
                              return RadioListTile(
                                title: Text(questions[cubit.currentIndex]
                                    ['options'][index]),
                                value: index + 1,
                                groupValue: cubit.selectedOption,
                                onChanged: (int? value) {
                                  cubit.filmChooseRadio(value!);
                                },
                              );
                            },
                          ),

                          const Divider(
                              color: Colors.black, indent: 30, endIndent: 30),
                          Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Center(
                              child: MaterialButton(
                                color: Colors.black,
                                child: Text(
                                  cubit.currentIndex < questions.length - 1
                                      ? "Next"
                                      : "Submit",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                                onPressed: () {
                                  if (cubit.currentIndex <
                                      questions.length - 1) {
                                    cubit.nextQuestion();
                                  } else {
                                    cubit.submitAnswers();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "Form submitted! Answers: ${cubit.answers}",
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ),

                          Center(
                            child: Image.asset(
                              "assets/img/toppng.com-movies-clipart-1271x1150-removebg-preview.png",
                              height: 200,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
