import 'custom_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    required this.date,
    this.imageUrl = '',
    required this.numOfLikes,
  });

  final String name;
  final String post;
  // Post Content
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfile)
              ? print('')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: description,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: profileImageUrl,
                    ),
                  ),
                );
        },
        child: Row(
          children: [
            (profileImageUrl == '')
                ? CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundColor: Colors.grey.shade300,
                    child: Icon(icon.icon, size: ScreenUtil().setSp(18)),
                  )
                : CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundImage: profileImageUrl.startsWith('http://') ||
                            profileImageUrl.startsWith('https://')
                        ? NetworkImage(profileImageUrl)
                        : AssetImage(profileImageUrl) as ImageProvider,
                  ),
            SizedBox(
              width: ScreenUtil().setWidth(10),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
                SizedBox(
                  height: ScreenUtil().setHeight(5),
                ),
                CustomText(
                  text: date,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey.shade400,
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final image = imageUrl.isEmpty
        ? icon
        : CircleAvatar(backgroundImage: AssetImage(imageUrl));

    return ListTile(
      leading: image,
      title: CustomText(
        text: name,
        fontSize: ScreenUtil().setSp(14),
        color: Colors.grey,
      ),
      subtitle: CustomText(
        text: '$post $description',
        fontSize: ScreenUtil().setSp(16),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
