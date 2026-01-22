import 'package:flutter/material.dart';

class VerifyButtonWidget extends StatelessWidget {
  const VerifyButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(onPressed: () {}, child: Text('Verify')),
        SizedBox(width: 20),
        ElevatedButton(onPressed: () {}, child: Text('Login')),
        SizedBox(width: 20),
      ],
    );
  }
}
