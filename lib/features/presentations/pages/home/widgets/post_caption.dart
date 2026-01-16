import 'package:flutter/material.dart';

class PostCaption extends StatelessWidget {
  const PostCaption({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'rohit_its_09 ',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: 'Lorem ipsum dolor sit amet...'),
          ],
        ),
      ),
    );
  }
}
