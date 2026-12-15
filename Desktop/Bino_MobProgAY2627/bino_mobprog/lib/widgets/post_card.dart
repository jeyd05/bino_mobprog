import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _numOfLikes;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: _numOfLikes,
          imageUrl: widget.hasImage ? (widget.imagePath ?? '') : '',
          profileImageUrl: widget.avatarPath ?? '',
          // keeps the card's like count in sync with the detail screen
          onLikesChanged: (likes) {
            setState(() {
              _numOfLikes = likes;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _openDetail,
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 3.w),
                            Icon(Icons.public, color: Colors.grey, size: 15.sp),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: widget.postContent,
                fontSize: 14.sp,
                color: Colors.black,
              ),
              if (widget.hasImage) ...[
                SizedBox(height: 8.h),
                if (widget.imagePath == null ||
                    widget.imagePath!.trim().isEmpty)
                  _imageFallback()
                else
                  _buildPostImage(widget.imagePath!),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _numOfLikes++;
                      });
                    },
                    icon: const Icon(Icons.thumb_up, color: fbDarkPrimary),
                    label: CustomText(
                      text: _numOfLikes.toString(),
                      fontSize: 12.sp,
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _openDetail,
                    icon: const Icon(Icons.comment, color: fbDarkPrimary),
                    label: const CustomText(
                      text: 'Comment',
                      fontSize: 12,
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: fbDarkPrimary),
                    label: const CustomText(
                      text: 'Share',
                      fontSize: 12,
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    final avatarPath = widget.avatarPath;
    if (avatarPath == null || avatarPath.trim().isEmpty) {
      return const CircleAvatar(
        backgroundColor: Color(0xFFE4E6EB),
        child: Icon(Icons.person, color: Colors.grey),
      );
    }

    return CircleAvatar(
      backgroundColor: const Color(0xFFE4E6EB),
      child: ClipOval(
        child: SizedBox(
          width: 40,
          height: 40,
          child: avatarPath.startsWith('http')
              ? Image.network(
                  avatarPath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Icon(Icons.person),
                )
              : Image.asset(
                  avatarPath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Icon(Icons.person),
                ),
        ),
      ),
    );
  }

  Widget _buildPostImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        height: 220,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _imageFallback(),
      );
    }
    return Image.asset(
      path,
      height: 220,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _imageFallback(),
    );
  }

  Widget _imageFallback() {
    return const SizedBox(
      height: 220,
      width: double.infinity,
      child: ColoredBox(
        color: Color(0xFFE4E6EB),
        child: Icon(Icons.image_not_supported, color: Colors.grey, size: 48),
      ),
    );
  }
}
