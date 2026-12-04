import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  bool _isNetworkSource(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildLeadingVisual() {
    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setSp(50),
        height: ScreenUtil().setSp(50),
        child: Center(child: icon),
      );
    }

    final trimmed = imageUrl.trim();
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        child: Icon(
          Icons.person,
          size: ScreenUtil().setSp(30),
          color: Colors.grey[700],
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(25.r),
      child: _isNetworkSource(trimmed)
          ? Image.network(
              trimmed,
              width: ScreenUtil().setSp(50),
              height: ScreenUtil().setSp(50),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundColor: Colors.grey[200],
                child: Icon(
                  Icons.person,
                  size: ScreenUtil().setSp(30),
                  color: Colors.grey[700],
                ),
              ),
            )
          : Image.asset(
              trimmed,
              width: ScreenUtil().setSp(50),
              height: ScreenUtil().setSp(50),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundColor: Colors.grey[200],
                child: Icon(
                  Icons.person,
                  size: ScreenUtil().setSp(30),
                  color: Colors.grey[700],
                ),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildLeadingVisual(),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

typedef CustomInfo = CustomInformation;