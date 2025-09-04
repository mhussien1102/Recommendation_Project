abstract class QuestionState {}

class QuestionInit extends QuestionState {}

class Chooseradio extends QuestionState {
  final int selectedOption;

  Chooseradio(this.selectedOption);
}

class QuestionChanged extends QuestionState {
  final int questionIndex;

  QuestionChanged(this.questionIndex);
}

class Qinsert extends QuestionState {}
