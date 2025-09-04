import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final bool passwordVisible;

  const LoginState({this.passwordVisible = false});

  LoginState copyWith({bool? passwordVisible}) {
    return LoginState(
      passwordVisible: passwordVisible ?? this.passwordVisible,
    );
  }

  @override
  List<Object?> get props => [passwordVisible];
}
