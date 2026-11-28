import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, dynamic>> _posts = [
    {
      'userName': 'Karlito',
      'postContent': 'Wazzup facebook!',
      'numOfLikes': 10094,
      'date': 'October 11, 1969',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': 'assets/images/jose.png',
    },
    {
      'userName': 'Aston Sayver',
      'postContent': 'My pet happy dog!',
      'numOfLikes': 149,
      'hasImage': true,
      'imagePath': null,
      'avatarPath': null, 
      'date': 'November 19, 2026',
    },
    {
      'userName': 'Maria Sophia',
      'postContent': 'bHebe QhUoe!',
      'numOfLikes': 320,
      'date': 'November 22, 2026',
      'hasImage': true,
      'imagePath': 'assets/images/sophia.png',
      'avatarPath': null,
    },
    {
      'userName': 'Gerrymie',
      'postContent': 'Finally finished the school project!',
      'numOfLikes': 87,
      'date': 'November 21, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
    {
      'userName': 'Miguel',
      'postContent': 'Sunrise by the lake. Worth waking up early for.',
      'numOfLikes': 412,
      'hasImage': true,
      'imagePath': 'assets/images/elias.png',
      'avatarPath': null,
      'date': 'November 20, 2026',
    },
    {
      'userName': 'Jana',
      'postContent': 'merienda, ano tara?',
      'numOfLikes': 345,
      'date': 'November 20, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
    {
      'userName': 'Hali Burton',
      'postContent': 'Quiz tomorrow. Send help.',
      'numOfLikes': 12,
      'date': 'November 18, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
    {
      'userName': 'Allen',
      'postContent': 'coding....',
      'numOfLikes': 560,
      'date': 'November 17, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
    {
      'userName': 'Hanry',
      'postContent': 'Look at my new setup!',
      'numOfLikes': 230,
      'date': 'November 15, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
    {
      'userName': 'Jeyd',
      'postContent': 'Weekend plans? Anyone?',
      'numOfLikes': 99,
      'date': 'November 14, 2026',
      'hasImage': false,
      'imagePath': null,
      'avatarPath': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        final String? imagePath = post['imagePath'] as String?;
        final bool hasImage =
            (post['hasImage'] as bool?) == true &&
            imagePath != null &&
            imagePath.isNotEmpty;

        return NewsFeedCard(
          userName: (post['userName'] as String?) ?? '',
          postContent: (post['postContent'] as String?) ?? '',
          numOfLikes: (post['numOfLikes'] as int?) ?? 0,
          hasImage: hasImage,
          imagePath: hasImage ? imagePath : null,
          avatarPath: post['avatarPath'] as String?,
          date: (post['date'] as String?) ?? '',
        );
      },
    );
  }
}