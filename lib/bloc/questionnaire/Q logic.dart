

import 'package:bloc/bloc.dart';
import 'package:final_project/bloc/questionnaire/Q%20state.dart';


class Qlogic extends Cubit<Qstate> {
  Qlogic(super.initialState);

  List<int> selectedAnswers = [];



  void chooseradio(int value){
    emit(Chooseradio(value,selectedAnswers));
  }
  List<int> getSelectedAnswers() {
    return selectedAnswers;  // Return the list of selected answers
  }
}






