import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/home_app_bar.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/image_post.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/post_actions.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/post_caption.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/post_header.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/widgets/story_list_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: const [
          HomeAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StoryListView(),
                PostHeader(),
                ImagePost(),
                PostActions(),
                PostCaption(),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
