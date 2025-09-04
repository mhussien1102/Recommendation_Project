import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../bloc/system requirments/S Logic.dart';
import '../bloc/system requirments/S state.dart';
import '../components/btn.dart';
import '../components/loading screen.dart';
import '../components/textfo.dart';
import 'SystemRequirmentsAi.dart';

class SystemRequirments extends StatelessWidget {
  late TextEditingController Cpu = TextEditingController();
  late TextEditingController Gpu = TextEditingController();
  late TextEditingController Ram = TextEditingController();
  late TextEditingController Game = TextEditingController();
  late String email;

  final formKey = GlobalKey<FormState>();

  SystemRequirments(this.email);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SystemRequirmentsCubit(),
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.black,
            title: Text("System Requirments"),
            centerTitle: true,
          ),
          body: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: BlocConsumer<SystemRequirmentsCubit,
                    SystemRequirmentsState>(
                  listener: (context, state) {
                    if (state is SystemRequirmentsValid) {
                      // Show loading screen after validation
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LoadingScreen()),
                      );

                      // Async API call (Google Generative AI)
                      _submitForm(context);
                    } else if (state is SystemRequirmentsInvalid) {
                      // Show error message if validation fails
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.errorMessage)),
                      );
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      children: [
                        // CPU Field
                        Text(
                          "Type of Cpu",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        Textfo(
                            label: "Cpu",
                            icon: Icon(Icons.east_outlined),
                            t1: Cpu),
                        SizedBox(height: 30),

                        // GPU Field
                        Text(
                          "Type of Gpu",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        Textfo(
                            label: "Gpu",
                            icon: Icon(Icons.east_outlined),
                            t1: Gpu),
                        SizedBox(height: 30),

                        // RAM Field
                        Text(
                          "Number of Ram",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        Textfo(
                            label: "Ram",
                            icon: Icon(Icons.east_outlined),
                            t1: Ram),
                        SizedBox(height: 30),

                        // Game Field
                        const Text(
                          "Game Name",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        Textfo(
                            label: "Game",
                            icon: Icon(Icons.east_outlined),
                            t1: Game),
                        SizedBox(height: 30),

                        // Submit Button
                        Btn(
                          txt: "Submit",
                          onPressed: () {
                            // Validate fields on button press
                            context
                                .read<SystemRequirmentsCubit>()
                                .validateFields(
                                  Cpu.text,
                                  Gpu.text,
                                  Ram.text,
                                  Game.text,
                                );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submitForm(BuildContext context) async {
    List<String> systemanswers = [
      Cpu.text,
      Gpu.text,
      Ram.text,
      Game.text,
    ];

    // Initialize the AI model
    final model = GenerativeModel(
      model: 'gemini-1.5-flash-latest',
      apiKey: "AIzaSyA8NzGmQst61096N4e7lfVfVaaGyxirwag",
    );

    // Generate the prompt
    final prompt =
        "The user will enter their CPU, GPU, RAM, and game name in systemanswers list and wants to check if their PC can operate this game or not. Return only 'yes' or 'no'. The system details are: ${systemanswers}";

    // Generate content using the AI model
    final content = [Content.text(prompt)];
    final response = await model.generateContent(content);

    // After the response is received, pop the loading screen and navigate to the result page
    Navigator.pop(context); // Pop the loading screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Systemrequirmentsai(
          text: response.text!,
          email: email,
        ),
      ),
    );
  }
}
