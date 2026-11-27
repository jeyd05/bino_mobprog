import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';
class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Jose Protacio Rizal',
      'postContent': 'Wazzup facebook!',
      'numOfLikes': 10094,
      'date': 'October 11, 1969',
      'avatarPath': 'assets/icons/.png',
    },
    {
      'userName': 'Ashton Xavier Maitim',
      'postContent': 'My pet happy dog!',
      'numOfLikes': 149,
      'hasImage': true,
      'imagePath': 'assets/images/dog.jpg',
      'avatarPath': 'assets/icons/.png',
      'date': 'November 19, 2026',
    },
    {
      'userName': 'Maria Clara',
      'postContent': 'Sunday mass was so peaceful today.',
      'numOfLikes': 320,
      'date': 'November 22, 2026',
    },
    {
      'userName': 'Crisostomo Ibarra',
      'postContent': 'Finally finished the school project!',
      'numOfLikes': 87,
      'hasImage': true,
      'date': 'November 21, 2026',
    },
    {
      'userName': 'Elias',
      'postContent': 'Sunrise by the lake. Worth waking up early for.',
      'numOfLikes': 412,
      'hasImage': true,
      'imagePath': 'assets/images/dog.jpg',
      'date': 'November 20, 2026',
    },
    {
      'userName': 'Sisa',
      'postContent': 'Anyone up for merienda later?',
      'numOfLikes': 45,
      'date': 'November 20, 2026',
    },
    {
      'userName': 'Basilio',
      'postContent': 'Quiz tomorrow. Send help.',
      'numOfLikes': 12,
      'date': 'November 18, 2026',
    },
    {
      'userName': 'Padre Florentino',
      'postContent': 'Reminder: stay hydrated and take breaks while coding.',
      'numOfLikes': 560,
      'date': 'November 17, 2026',
    },
    {
      'userName': 'Kapitan Tiago',
      'postContent': 'Look at my new setup!',
      'numOfLikes': 230,
      'hasImage': true,
      'date': 'November 15, 2026',
    },
    {
      'userName': 'Dona Victorina',
      'postContent': 'Weekend plans? Anyone?',
      'numOfLikes': 99,
      'date': 'November 14, 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post['userName'],
          postContent: post['postContent'],
          numOfLikes: post['numOfLikes'] ?? 0,
          hasImage: post['hasImage'] ?? false,
          imagePath: post['imagePath'],
          avatarPath: post['avatarPath'],
          date: post['date'],
        );
      },
    );
  }
}
