import 'package:equatable/equatable.dart';

abstract class MobileAuthEvent extends Equatable {
  const MobileAuthEvent();

  @override
  List<Object> get props => [];
}

class SendOtpEvent extends MobileAuthEvent {
  final String phoneNumber;
  const SendOtpEvent(this.phoneNumber);

  @override
  List<Object> get props => [phoneNumber];
}

class VerifyOtpEvent extends MobileAuthEvent {
  final String otp;
  const VerifyOtpEvent(this.otp);

  @override
  List<Object> get props => [otp];
}

class OtpSentInternal extends MobileAuthEvent {
  final String verificationId;
  final String phoneNumber;

  const OtpSentInternal(this.verificationId, this.phoneNumber);
}

class OtpFailedInternal extends MobileAuthEvent {
  final String message;

  const OtpFailedInternal(this.message);
}

class OtpAutoVerifiedInternal extends MobileAuthEvent {
  const OtpAutoVerifiedInternal();
}

