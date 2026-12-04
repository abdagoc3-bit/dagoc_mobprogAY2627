import '../widgets/custom_info.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = [
    {
      'name': 'Johanna Mikayla',
      'post': 'Study session ☕',
      'description': 'Liked your post',
      'imageUrl': '',
    },
    {
      'name': 'Hallee Dumlan',
      'post': 'Study session ☕',
      'description': 'Commented: Sama next time!',
      'imageUrl': 'assets/images/haliavatar.png',
    },
    {
      'name': 'Bea Bunda',
      'post': 'Coffee run before 8 AM class',
      'description': 'Shared your post',
      'imageUrl': 'assets/images/beabunda.png',
    },
    {
      'name': 'Jade Bino',
      'post': 'Finally, she said yes!',
      'description': 'Liked your comment',
      'imageUrl': 'assets/images/jadeavatar.png',
    },
    {
      'name': 'Chloe Santos',
      'post': 'Group meeting later at 7 PM',
      'description': 'Tagged you in a post',
      'imageUrl': 'https://picsum.photos/id/1062/200/200',
    },
    {
      'name': 'Liam Cruz',
      'post': 'Sunset view from the rooftop',
      'description': 'Liked your post',
      'imageUrl': '',
    },
    {
      'name': 'Sofia Lim',
      'post': 'New desk setup for coding, yippie',
      'description': 'Replied to your comment',
      'imageUrl': 'assets/images/karlavatar.png',
    },
    {
      'name': 'Ashton Maitim',
      'post': 'Samgyup after finals?',
      'description': 'Commented: G na agad!',
      'imageUrl': 'assets/images/ashtonavatar.png',
    },
    {
      'name': 'Himaware',
      'post': 'Finally, she said yes!',
      'description': 'Liked your post',
      'imageUrl': 'assets/images/himawareavatar.png',
    },
    {
      'name': 'Av Rae',
      'post': 'Rainy afternoon playlist 🎶',
      'description': 'Shared your post',
      'imageUrl': 'assets/images/avraeavatar.png',
    },
    {
      'name': 'Jerrymie Liwag',
      'post': 'Merienda time! Siopao & milk tea',
      'description': 'Commented: Pahingi naman!',
      'imageUrl': 'assets/images/jmavatar.png',
    },
    {
      'name': 'Noah Aquino',
      'post': 'Weekend unwind at the park',
      'description': 'Liked your post',
      'imageUrl': '',
    },
    {
      'name': 'Mikaela Gomez',
      'post': 'Capstone defense throwback',
      'description': 'Tagged you in a photo',
      'imageUrl': 'assets/images/my_avatar.png',
    },
    {
      'name': 'Hallee Dumlan',
      'post': 'Coffee run before 8 AM class',
      'description': 'Liked your post',
      'imageUrl': 'assets/images/haliavatar.png',
    },
    {
      'name': 'Jade Bino',
      'post': 'Samgyup after finals?',
      'description': 'Replied to your comment',
      'imageUrl': 'assets/images/jadeavatar.png',
    },
    {
      'name': 'Justin Enrile',
      'post': 'New desk setup for coding, yippie',
      'description': 'Liked your comment',
      'imageUrl': 'https://picsum.photos/id/1074/200/200',
    },
    {
      'name': 'Camille Diaz',
      'post': 'Lab activity done!',
      'description': 'Commented: Ang bilis ah!',
      'imageUrl': '',
    },
    {
      'name': 'Karl De Leon',
      'post': 'Rainy afternoon playlist 🎶',
      'description': 'Shared your post',
      'imageUrl': 'assets/images/karlavatar.png',
    },
    {
      'name': 'Ashton Maitim',
      'post': 'Sunset view from the rooftop',
      'description': 'Liked your post',
      'imageUrl': 'assets/images/ashtonavatar.png',
    },
    {
      'name': 'Himaware',
      'post': 'Study session ☕',
      'description': 'Commented: Sleep well din!',
      'imageUrl': 'assets/images/himawareavatar.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return notif.CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}