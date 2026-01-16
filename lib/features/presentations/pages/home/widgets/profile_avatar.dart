import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String image;
  final double size;
  final bool showBorder;

  const ProfileAvatar({
    super.key,
    required this.image,
    this.size = 30,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      padding: const EdgeInsets.all(2),
      decoration: showBorder
          ? const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFEDA75),
                  Color(0xFFFA7E1E),
                  Color(0xFFD62976),
                  Color(0xFF962FBF),
                  Color(0xFF4F5BD5),
                ],
              ),
            )
          : null,
      child: CircleAvatar(
        radius: size,
        backgroundColor: Colors.white,
        backgroundImage: AssetImage(image),
      ),
    );
  }
}
