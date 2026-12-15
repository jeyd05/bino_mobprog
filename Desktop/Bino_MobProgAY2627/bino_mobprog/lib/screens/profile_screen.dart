
import 'package:material_ui/material_ui.dart';
 
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
 
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
 
  static const posts = [
    {
      'content': 'ferris wheel.',
      'date': 'December 10',
      'likes': 248,
      'image': 'assets/images/ferris.png',
      'hasImage': true,
    },
    {
      'content':
          'Mobile and web applications development at National University.',
      'date': 'December 8',
      'likes': 186,
      'image': 'assets/images/flutter.png',
      'hasImage': true,
    },
    {
      'content': 'Effs foe life',
      'date': 'December 6',
      'likes': 154,
      'image': 'assets/images/effs.png',
      'hasImage': true,
    },
    {
      'content': '@ MOA.',
      'date': 'December 4',
      'likes': 132,
      'image': 'assets/images/moa.png',
      'hasImage': true,
    },
  ];
 
  // Kinukuha automatic ang photos mula sa posts na may image.
  static final photos = posts
      .where((post) => post['hasImage'] == true)
      .map((post) => post['image'] as String)
      .toList();
 
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          _ProfileHeader(),
          const TabBar(
            labelColor: Color(0xFF0167F8),
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    final image = post['image'] as String?;
                    return PostCard(
                      userName: 'Jade Ashley Bino',
                      postContent: post['content'] as String,
                      date: post['date'] as String,
                      numOfLikes: post['likes'] as int,
                      hasImage: true,
                      imagePath: image,
                      avatarPath: 'assets/images/jadepfp.png',
                    );
                  },
                ),
                const _AboutTab(),
                GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: photos.length,
                  itemBuilder: (context, index) =>
                      _PhotoTile(path: photos[index]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
 
class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundImage: AssetImage('assets/images/jadepfp.png'),
          ),
          const SizedBox(height: 12),
          Text(
            'Jade Ashley Bino',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '1.2K followers',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(width: 16),
              Text(
                '842 following',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  buttonName: 'Follow',
                  buttonType: 'elevated',
                  fontColor: Colors.white,
                  onPressed: null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomButton(
                  buttonName: 'Message',
                  buttonType: 'outlined',
                  outlineColor: const Color(0xFF0167F8),
                  onPressed: null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
 
class _AboutTab extends StatelessWidget {
  const _AboutTab();
 
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        CustomInfo(
          icon: Icons.school,
          title: 'National University, Manila',
          subtitle: 'BSIT - Mobile and Web Applications',
        ),
        CustomInfo(
          icon: Icons.location_on,
          title: 'Manila, Philippines',
          subtitle: 'Philippines',
        ),
        CustomInfo(
          icon: Icons.favorite,
          title: 'Jade Ashley Bino',
          subtitle: 'Aspiring mobile and web application developer',
        ),
        CustomInfo(
          icon: Icons.code,
          title: 'Flutter, Dart, and UI development',
        ),
      ],
    );
  }
}
 
class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.path});
 
  final String path;
 
  @override
  Widget build(BuildContext context) {
    Widget fallback() => const ColoredBox(
          color: Color(0xFFE4E6EB),
          child: Center(
            child: Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
          ),
        );
 
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: path.startsWith('http')
          ? Image.network(
              path,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback(),
            )
          : Image.asset(
              path, // dating hardcoded na 'assets/images/ferris.png'
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback(),
            ),
    );
  }
}
