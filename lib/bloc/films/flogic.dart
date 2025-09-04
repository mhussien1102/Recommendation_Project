import 'package:bloc/bloc.dart';
import 'fstate.dart';

class Filmlogic extends Cubit<Filmstate> {
  Filmlogic() : super(FilmInit());

  int currentIndex = 0;
  int selectedOption = 1;
  int totalQuestions = 10;

  // Store answers here (one answer per question)
  List<int> answers = List.filled(10, 0);

  /// Choose an option
  void filmChooseRadio(int option) {
    selectedOption = option;
    answers[currentIndex] = option; // Save answer
    emit(FilmRadioChosen(option));
  }

  /// Go to next question
  void nextQuestion() {
    if (currentIndex < totalQuestions - 1) {
      currentIndex++;
      selectedOption = answers[currentIndex]; // restore saved option if any
      emit(FilmQuestionChanged(currentIndex));
    }
  }

  /// Submit the answers
  void submitAnswers() {
    emit(FilmSubmitted(answers));
  }
}
