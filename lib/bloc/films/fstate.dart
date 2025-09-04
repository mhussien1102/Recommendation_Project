abstract class Filmstate {}

class FilmInit extends Filmstate {}

class FilmRadioChosen extends Filmstate {
  final int selectedOption;
  FilmRadioChosen(this.selectedOption);
}

class FilmQuestionChanged extends Filmstate {
  final int questionIndex;
  FilmQuestionChanged(this.questionIndex);
}

class FilmSubmitted extends Filmstate {
  final List<int> answers;
  FilmSubmitted(this.answers);
}
