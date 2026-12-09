import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
_NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          notif.Notification(
            name: 'Vincent Carlos',
            post: 'Posted a status:',
            description: 'My idol, Kerwin Noha!',
            date: 'December 8',
            numOfLikes: 89,
            profileImageUrl: 'assets/fonts/icons/images/vincent.jpg',
          ),
          Divider(height: 1),
          notif.Notification(
            name: 'Shiela Cruz',
            post: 'Posted a status:',
            description: 'Hi guys, good morning!',
            date: 'December 5',
            numOfLikes: 100,
            profileImageUrl: 'assets/fonts/icons/images/shiela.jpg',
          ),
          Divider(height: 1),
          notif.Notification(
            name: 'Kerwin Noha',
            post: 'Posted a status:',
            description: 'Follow niyo ako guys hehe.',
            date: 'December 5',
            numOfLikes: 54,
            profileImageUrl: 'assets/fonts/icons/images/kerwin noha.jpg',
          ),
          Divider(height: 1),
          notif.Notification(
            name: 'Neil Alejaga',
            post: 'Posted a status:',
            description: 'Good morning everyone! Have a great day ahead.',
            date: 'December 2',
            numOfLikes: 200,
            profileImageUrl: 'assets/fonts/icons/images/neil.jpeg',
          ),
          Divider(height: 1),
          notif.Notification(
            name: 'Shiela Cruz',
            post: 'Posted a photo:',
            description: 'Catching sunsets here at La Union!',
            date: 'November 17',
            numOfLikes: 100,
            profileImageUrl: 'assets/fonts/icons/images/shiela.jpg',
            imageUrl: 'assets/fonts/icons/images/sunset.jpg',
          ),
          Divider(height: 1),
        ],
      ),
    );
  }
}
