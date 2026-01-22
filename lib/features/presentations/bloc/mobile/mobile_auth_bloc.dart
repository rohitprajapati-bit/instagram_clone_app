import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'mobile_auth_event.dart';
import 'mobile_auth_state.dart';

class MobileAuthBloc extends Bloc<MobileAuthEvent, MobileAuthState> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  String _verificationId = '';

  MobileAuthBloc() : super(MobileAuthInitial()) {
    // 🔹 SEND OTP
    on<SendOtpEvent>(_sendOtp);

    // 🔹 INTERNAL EVENTS
    on<OtpSentInternal>(_onOtpSent);
    on<OtpFailedInternal>(_onOtpFailed);

    // 🔹 VERIFY OTP
    on<VerifyOtpEvent>(_verifyOtp);
  }

  // ---------------- SEND OTP ----------------
  Future<void> _sendOtp(
    SendOtpEvent event,
    Emitter<MobileAuthState> emit,
  ) async {
    emit(MobileAuthLoading());

    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: '+91${event.phoneNumber}',

      verificationCompleted: (credential) async {
        await _firebaseAuth.signInWithCredential(credential);
        add(const OtpAutoVerifiedInternal());
      },

      verificationFailed: (e) {
        add(OtpFailedInternal(e.message ?? 'OTP Failed'));
      },

      codeSent: (verificationId, _) {
        add(OtpSentInternal(verificationId, event.phoneNumber));
      },

      codeAutoRetrievalTimeout: (verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  // ---------------- OTP SENT ----------------
  void _onOtpSent(OtpSentInternal event, Emitter<MobileAuthState> emit) {
    _verificationId = event.verificationId;
    emit(OtpSentState(event.phoneNumber));
  }

  // ---------------- OTP FAILED ----------------
  void _onOtpFailed(OtpFailedInternal event, Emitter<MobileAuthState> emit) {
    emit(AuthErrorState(event.message));
  }

  // ---------------- AUTO VERIFIED ----------------
  void _onAutoVerified(
    OtpAutoVerifiedInternal event,
    Emitter<MobileAuthState> emit,
  ) {
    emit(AuthSuccessState());
  }

  // ---------------- VERIFY OTP ----------------
  Future<void> _verifyOtp(
    VerifyOtpEvent event,
    Emitter<MobileAuthState> emit,
  ) async {
    emit(MobileAuthLoading());

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId,
        smsCode: event.otp,
      );

      await _firebaseAuth.signInWithCredential(credential);
      emit(AuthSuccessState());
    } catch (_) {
      emit(const AuthErrorState('Invalid OTP'));
    }
  }
}
