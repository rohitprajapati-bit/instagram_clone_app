import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/story/story_item.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/story/story_model.dart';

final stories = [
  StoryModel(image: 'assets/png_images/rohit_profile.jpeg', isMe: true),
  StoryModel(image: 'assets/png_images/rohit.jpg', isMe: false),
  StoryModel(image: 'assets/png_images/rohit.jpg', isMe: false),
];

class StoryListView extends StatelessWidget {
  const StoryListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return StoryItem(image: story.image, isMe: story.isMe);
        },
      ),
    );
  }
}
