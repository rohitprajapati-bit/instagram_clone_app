import 'package:flutter/material.dart';

class ImagePost extends StatelessWidget {
  final String image;

  const ImagePost({
    super.key,
    this.image = 'assets/png_images/rohit.jpg',
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
