


abstract class SystemRequirmentsState {}

class SystemRequirmentsInitial extends SystemRequirmentsState {}

class SystemRequirmentsValid extends SystemRequirmentsState {}

class SystemRequirmentsInvalid extends SystemRequirmentsState {
  final String errorMessage;

  SystemRequirmentsInvalid(this.errorMessage);
}
