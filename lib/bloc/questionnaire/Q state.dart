// // abstract class Qstate{}
// //
// //
// // class InitQ extends Qstate{}
// //
// // class Qupdate extends Qstate{}
// //
// // class Qreset extends Qstate{}
// //
// //

abstract class Qstate{}

class Qinit extends Qstate {}
class Qinsert extends Qstate {}
class Chooseradio extends Qstate {
 final int selectedOption;
  Chooseradio(this.selectedOption, this.selectedAnswers, );
 final List<int> selectedAnswers;
}



