import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/pages/bottom_nav/bottom_nav_svg_item.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap:onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      items: [
        BottomNavigationBarItem(
          icon: BottomNavSvgItem(
            asset: 'assets/svg_images/home.svg',
            isActive: currentIndex == 0,
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: BottomNavSvgItem(
            asset: 'assets/svg_images/search.svg',
            isActive: currentIndex == 1,
          ),
          label: '',
        ),

        BottomNavigationBarItem(
          icon: BottomNavSvgItem(
            asset: 'assets/svg_images/reel.svg',
            isActive: currentIndex == 2,
          ),
          label: '',
        ),

        BottomNavigationBarItem(
          icon: BottomNavSvgItem(
            asset: 'assets/svg_images/Heart.svg',
            isActive: currentIndex == 3,
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: currentIndex == 4
                  ? Border.all(color: Colors.black, width: 2)
                  : null,
            ),
            child: CircleAvatar(
              radius: 12,
              backgroundImage: AssetImage(
                'assets/png_images/rohit_profile.jpeg',
              ),
            ),
          ),
          label: '',
        ),
      ],
    );
  }
}
