import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostActions extends StatelessWidget {
  const PostActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/svg_images/Heart.svg',
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              const SizedBox(width: 5),
              Text('1.2K', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(width: 15),
          Row(
            children: [
              SvgPicture.asset(
                'assets/svg_images/Comment.svg',
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              const SizedBox(width: 5),
              Text('1K', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(width: 15),
          SvgPicture.asset(
            'assets/svg_images/share.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
          ),
          const Spacer(),
          SvgPicture.asset(
            'assets/svg_images/save.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
