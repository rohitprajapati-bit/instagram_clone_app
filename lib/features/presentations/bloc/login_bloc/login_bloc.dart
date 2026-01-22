import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_clone_app/core/utils/enums.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<ChangeEmail>(_changeEmail);
    on<ChangePassword>(_changePassword);
    on<SubmitButtonPressed>(_submitButtonPressed);
  }

  void _changeEmail(ChangeEmail event, Emitter<LoginState> emit) {
    emit(state.copyWith(email: event.email));
  }

  void _changePassword(ChangePassword event, Emitter<LoginState> emit) {
    emit(state.copyWith(password: event.password));
  }

  void _submitButtonPressed(
    SubmitButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    final FirebaseAuth auth = FirebaseAuth.instance;

    emit(state.copyWith(loginStatus: Status.loading));

    await auth
        .signInWithEmailAndPassword(
          email: state.email,
          password: state.password,
        )
        .then((value) async {
          emit(
            state.copyWith(
              loginStatus: Status.success,
              massage: 'Registered Success',
            ),
          );
        })
        .onError((error, stackTrace) {
          emit(
            state.copyWith(
              loginStatus: Status.failure,
              massage: error.toString(),
            ),
          );
        });

    // await loginRepository
    //     .loginApi(data)
    //     .then((value) async {
    //       if (value.error.isNotEmpty) {
    //         emit(
    //           state.copyWith(
    //             massage: value.error.toString(),
    //             loginStatus: Status.failure,
    //           ),
    //         );
    //       } else {
    //         await SessionController().svaUserInPreference(value);
    //         await SessionController().getUserFromPreference();

    //         emit(
    //           state.copyWith(
    //             massage: 'Login Success',
    //             loginStatus: Status.success,
    //           ),
    //         );
    //       }
    //     })
    //     .onError((error, stackTrace) {
    //       emit(
    //         state.copyWith(
    //           massage: error.toString(),
    //           loginStatus: Status.failure,
    //         ),
    //       );
    //     });
  }
}
