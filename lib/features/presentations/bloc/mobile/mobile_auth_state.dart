import 'package:equatable/equatable.dart';


abstract class MobileAuthState extends Equatable {
  const MobileAuthState();

  @override
  List<Object?> get props => [];
}

class MobileAuthInitial extends MobileAuthState {}

class MobileAuthLoading extends MobileAuthState {}

class OtpSentState extends MobileAuthState {
  final String phoneNumber;

  const OtpSentState(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

class AuthSuccessState extends MobileAuthState {}

class AuthErrorState extends MobileAuthState {
  final String message;

  const AuthErrorState(this.message);

  @override
  List<Object?> get props => [message];
}

