import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:galabay_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? profileImage;
  final String? postImage;
  final String? avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.profileImage,
    this.postImage,
    this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                profileImage != null
                    ? CircleAvatar(
                        radius: ScreenUtil().setSp(18),
                        backgroundImage: AssetImage(profileImage!),
                      )
                    : const Icon(Icons.person),
                SizedBox(width: screenUtilWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: screenUtilIconSize,
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
             if (postImage != null && postImage!.isNotEmpty)
            postImage!.startsWith('http')
            ? Image.network(postImage!, fit: BoxFit.cover) 
            : Image.asset(postImage!, fit: BoxFit.cover)
            else if (hasImage == true)
              Container(
                width: double.infinity,
                height: ScreenUtil().setHeight(200),
                color: Colors.grey[300],
                child: const Center(
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    print("Like button pressed");
                    },
                    icon: Icon(Icons.thumb_up_alt_outlined, color: Colors.grey, size: 20),
                    label: Text('${numOfLikes ?? 0}', style: TextStyle(color: Colors.grey)),
                    ),
                TextButton.icon(
                  onPressed: () {
                    print("Comment button pressed");
                    },
                    icon: Icon(Icons.comment_outlined, color: Colors.grey),
                    label: Text('Comment', style: TextStyle(color: Colors.grey)),
                    ),
                TextButton.icon(
                  onPressed: () {
                    print("Share button pressed");
                    },
                    icon: Icon(Icons.share_outlined, color: Colors.grey),
                    label: Text('Share', style: TextStyle(color: Colors.grey)),
                    ),
              ],
            ),
           Row(
 children: [
   avatarImage != null && avatarImage!.isNotEmpty
   ? CircleAvatar(
       radius: 20,
       backgroundImage: avatarImage!.startsWith('http')
           ? NetworkImage(avatarImage!) as ImageProvider
           : AssetImage(avatarImage!) as ImageProvider,
     )
   : const CircleAvatar(
       radius: 20,
       child: Icon(Icons.person), // This is your fallback if image is empty!
     ),
   SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setWidth(10),
                      0,
                      0,
                      0,
                    ),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}