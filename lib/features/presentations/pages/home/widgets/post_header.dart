import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/profile_avatar.dart';

class PostHeader extends StatelessWidget {
  const PostHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        ProfileAvatar(image: 'assets/png_images/rohit_profile.jpeg', size: 15),
        Text('rohit_its_09', style: TextStyle(fontWeight: FontWeight.bold)),
        Spacer(),
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.more_vert),
        ),
      ],
    );
  }
}
