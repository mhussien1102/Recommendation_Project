import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_project/bloc/Q/qstate.dart';

class QuestionLogic extends Cubit<QuestionState> {
  QuestionLogic() : super(QuestionInit());

  int currentIndex = 0;

  int totalQuestions = 10;

  int selectedOption = 1;

  void chooseradio(int option) {
    selectedOption = option;
    emit(Chooseradio(selectedOption));
  }

  void nextQuestion() {
    if (currentIndex < totalQuestions - 1) {
      currentIndex++;
      emit(QuestionChanged(currentIndex));
    }
  }

  void submitAnswers() {
    emit(Qinsert());
  }
}
