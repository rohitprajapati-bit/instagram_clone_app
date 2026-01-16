import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavSvgItem extends StatelessWidget {
  final String asset;
  final bool isActive;
  const BottomNavSvgItem({super.key, required this.asset, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      colorFilter: ColorFilter.mode(
        isActive ? Colors.black : Colors.grey,
        BlendMode.srcIn,
      ),
      height: 20,
      width: 20,
    );
  }
}
