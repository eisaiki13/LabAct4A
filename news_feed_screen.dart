import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, Object>> posts = [
    {
      'userName': 'Vincent Carlos',
      'postContent': 'My idol, Kerwin Noha!',
      'numOfLikes': 89,
      'date': 'December 8',
    },
    {
      'userName': 'Shiela Cruz',
      'postContent': 'Hi guys, good morning!',
      'numOfLikes': 100,
      'date': 'December 5',
    },
    {
      'userName': 'Kerwin Noha',
      'postContent': 'Follow niyo ako guys hehe.',
      'numOfLikes': 54,
      'date': 'December 5',
      'imageUrl': 'assets/fonts/icons/images/kerwin noha.jpg',
    },
    {
      'userName': 'Neil Alejaga',
      'postContent': 'Good morning everyone! Have a great day ahead.',
      'numOfLikes': 200,
      'date': 'December 2',
    },
    {
      'userName': 'Shiela Cruz',
      'postContent': 'Catching sunsets here at La Union!',
      'numOfLikes': 100,
      'date': 'November 17',
      'imageUrl': 'assets/fonts/icons/images/sunset.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          date: post['date'] as String,
          profileImageUrl: switch (post['userName']) {
            'Kerwin Noha' => 'assets/fonts/icons/images/kerwin noha.jpg',
            'Shiela Cruz' => 'assets/fonts/icons/images/shiela.jpg',
            'Vincent Carlos' => 'assets/fonts/icons/images/vincent.jpg',
            'Neil Alejaga' => 'assets/fonts/icons/images/neil.jpeg',
            _ => null,
          },
          imageUrl: post['imageUrl'] as String?,
        );
      },
    );
  }
}
