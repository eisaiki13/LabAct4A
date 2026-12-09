import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? profileImageUrl;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.profileImageUrl,
    this.imageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _likes--;
      } else {
        _isLiked = true;
        _likes++;
      }
    });
  }

  Widget _buildAvatar() {
    final String avatar = (widget.profileImageUrl ?? '').trim();
    if (avatar.isEmpty) {
      return CircleAvatar(
        radius: 20,
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person, color: Colors.black54),
      );
    }

    if (avatar.startsWith('http://') || avatar.startsWith('https://')) {
      return CircleAvatar(
        radius: 20,
        backgroundColor: Colors.grey[200],
        backgroundImage: NetworkImage(avatar),
      );
    }

    return CircleAvatar(
      radius: 20,
      backgroundColor: Colors.grey[200],
      backgroundImage: AssetImage(avatar),
    );
  }

  Widget? _buildPostImage() {
    final String img = (widget.imageUrl ?? '').trim();
    if (img.isEmpty) {
      return null;
    }

    if (img.startsWith('http://') || img.startsWith('https://')) {
      return Padding(
        padding: EdgeInsets.only(top: ScreenUtil().setHeight(10)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            img,
            width: double.infinity,
            height: ScreenUtil().setHeight(200),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: ScreenUtil().setHeight(160),
              color: Colors.grey[200],
              alignment: Alignment.center,
              child: const Icon(Icons.broken_image, color: Colors.grey),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: ScreenUtil().setHeight(10)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          img,
          width: double.infinity,
          height: ScreenUtil().setHeight(200),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: ScreenUtil().setHeight(160),
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: const Icon(Icons.image_not_supported, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget? postImage = _buildPostImage();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: widget.userName,
              postContent: widget.postContent,
              date: widget.date,
              numOfLikes: _likes,
              imageUrl: widget.imageUrl ?? '',
              profileImageUrl: widget.profileImageUrl ?? '',
            ),
          ),
        );
      },
      child: Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
        vertical: ScreenUtil().setHeight(8),
      ),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    _buildAvatar(),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(4)),
                            Icon(
                              Icons.public,
                              size: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(14),
              color: Colors.black87,
            ),
            ?postImage,
            SizedBox(height: ScreenUtil().setHeight(10)),
            const Divider(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    size: ScreenUtil().setSp(16),
                    color: _isLiked ? Colors.blue : Colors.grey[700],
                  ),
                  label: CustomText(
                    text: '$_likes',
                    fontSize: ScreenUtil().setSp(13),
                    color: _isLiked ? Colors.blue : Colors.grey[700] ?? Colors.grey,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.comment_outlined,
                    size: ScreenUtil().setSp(16),
                    color: Colors.grey[700],
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700] ?? Colors.grey,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(
                    Icons.share_outlined,
                    size: ScreenUtil().setSp(16),
                    color: Colors.grey[700],
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[700] ?? Colors.grey,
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
}
