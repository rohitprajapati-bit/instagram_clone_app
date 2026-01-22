import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_clone_app/config/routes/routes_name.dart';
import 'package:instagram_clone_app/features/presentations/bloc/mobile/mobile_auth_bloc.dart';
import 'package:instagram_clone_app/features/presentations/bloc/mobile/mobile_auth_event.dart';
import 'package:instagram_clone_app/features/presentations/bloc/mobile/mobile_auth_state.dart';

class PhoneLoginScreen extends StatelessWidget {
  PhoneLoginScreen({super.key});

  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MobileAuthBloc(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Phone Login')),
        body: BlocConsumer<MobileAuthBloc, MobileAuthState>(
          listener: (context, state) {
            if (state is AuthSuccessState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Login Successful')));
            }
            if (state is AuthErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is MobileAuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: 'Mobile Number',
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      if (phoneController.text.trim().length == 10) {
                        context.read<MobileAuthBloc>().add(
                          SendOtpEvent(phoneController.text.trim()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please enter a valid 10-digit number",
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text('Send OTP'),
                  ),

                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: 'Enter OTP'),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      context.read<MobileAuthBloc>().add(
                        VerifyOtpEvent(otpController.text),
                      );

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        RoutesName.homeScreen,
                        (route) => false,
                      );
                    },
                    child: const Text('Verify OTP'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
