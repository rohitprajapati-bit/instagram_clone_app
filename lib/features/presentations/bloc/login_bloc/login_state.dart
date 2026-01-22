part of 'login_bloc.dart';

class LoginState extends Equatable {
  final String email;
  final String password;

  final Status loginStatus;
  final String massage;

  const LoginState({
    this.email = '',
    this.password = '',

    this.loginStatus = Status.initial,
    this.massage = '',
  });

  LoginState copyWith({
    String? email,
    String? password,
    Status? loginStatus,
    String? massage,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      loginStatus: loginStatus ?? this.loginStatus,
      massage: massage ?? this.massage,
    );
  }

  @override
  List<Object> get props => [
    email,
    password,
    loginStatus,
    massage,
  ];
}
