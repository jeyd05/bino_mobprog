
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        NewsFeedCard(
          userName: 'Jade',
          postContent: '#CDCCHAMPS!',
          numOfLikes: 150,
          numOfComments: 18,
          date: 'November 14',
          hasImage: true,
          imagePath: 'assets/images/nu_lets.jpg',
          avatarPath: 'assets/images/pfp.png',
        ),
        NewsFeedCard(
          userName: 'Jade',
          postContent: 'Lets go Bulldogs!',
          numOfLikes: 320,
          numOfComments: 45,
          date: 'November 19',
          hasImage: true,
          imagePath: 'assets/images/nu_lets.jpg',
          avatarPath: 'assets/images/pfp.png',
        ),
      ],
    );
  }
}
