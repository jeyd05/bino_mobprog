import 'package:material_ui/material_ui.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<Map<String, String>> notifications = [
    {'name': 'Jose', 'message': 'liked your post.', 'time': '2 minutes ago'},
    {
      'name': 'Ashton',
      'message': 'commented on your photo: "Looking good!"',
      'time': '10 minutes ago',
    },
    {
      'name': 'Jm',
      'message': 'mentioned you in a comment.',
      'time': '26 minutes ago',
    },
    {
      'name': 'Karlito',
      'message': 'sent you a friend request.',
      'time': '12 hour ago',
    },
    {
      'name': 'Sophia Abegail',
      'message': 'shared your post.',
      'time': '23 hours ago',
    },
    {
      'name': 'Gerrymie',
      'message': 'reacted heart to your status.',
      'time': '5 hours ago',
    },
    {
      'name': 'Maria Sophia',
      'message': 'commented: "Congratulations!"',
      'time': '4 hours ago',
    },
    {
      'name': 'Aston Sayver',
      'message': 'liked your profile picture.',
      'time': '5 hours ago',
    },
    {'name': 'Luna', 'message': 'tagged you in a photo.', 'time': 'Yesterday'},
    {
      'name': 'Miguel',
      'message': 'invited you to an event.',
      'time': 'Yesterday',
    },
    {'name': 'Fiona', 'message': 'started following you.', 'time': 'Yesterday'},
    {
      'name': 'Daniella',
      'message': 'replied to your comment.',
      'time': 'Yesterday',
    },
    {
      'name': 'Ishabel',
      'message': 'mentioned you in her story.',
      'time': 'Yesterday',
    },
    {
      'name': 'Carlos',
      'message': 'invited you to like a page.',
      'time': '5 days ago',
    },
    {
      'name': 'Ashton',
      'message': 'loved your recent photo.',
      'time': '7 days ago',
    },
    {
      'name': 'Karl',
      'message': 'shared a memory with you.',
      'time': '6 days ago',
    },
    {
      'name': 'Sophia Abegail',
      'message': 'liked your comment.',
      'time': '5 days ago',
    },
    {
      'name': 'Allen',
      'message': 'sent you a birthday greeting.',
      'time': '3 days ago',
    },
    {'name': 'Migs', 'message': 'tagged you in a post.', 'time': '4 days ago'},
    {
      'name': 'Jm',
      'message': 'invited you to join a group.',
      'time': '5 days ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          indent: 16,
          endIndent: 16,
          color: Color(0xFFEEEEEE),
        ),
        itemBuilder: (context, index) {
          final notification = notifications[index];

          final name = notification['name']?.trim();
          final message = notification['message']?.trim();
          final time = notification['time']?.trim();
          return CustomInfo(
            icon: Icons.notifications,
            title: '${name?.isEmpty == false ? name : 'Someone'} '
                '${message?.isEmpty == false ? message : 'sent a notification.'}',
            subtitle: time?.isEmpty == false ? time : 'Recently',
           );
        },
      ),
    );
  }
}
