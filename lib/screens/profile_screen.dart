import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:galabay_mobprog/constants.dart';
import 'package:galabay_mobprog/widgets/custom_button.dart';
import 'package:galabay_mobprog/widgets/custom_text.dart';
import 'package:galabay_mobprog/widgets/custom_info.dart';
import 'package:galabay_mobprog/widgets/post_card.dart';
class ProfileScreen extends StatefulWidget {
 const ProfileScreen({super.key});
 @override
 State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen> {
 @override
 Widget build(BuildContext context) {
   return DefaultTabController(
     length: 3,
     child: Container(
       color: Colors.white,
       child: SingleChildScrollView(
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Stack(
               clipBehavior: Clip.none,
               children: [
                 Container(
                   height: 200,
                   decoration: BoxDecoration(
                     color: Colors.grey[300],
                     image: const DecorationImage(
                       image: NetworkImage(
                         'https://tse2.mm.bing.net/th/id/OIP.fHrhUrwaPbJo5T_PzUp1JQHaHq?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
                       ),
                       fit: BoxFit.cover,
                     ),
                   ),
                 ),
                 Positioned(
                   bottom: -50,
                   left: ScreenUtil().setWidth(20),
                   child: Stack(
                     alignment: Alignment.center,
                     children: [
                       CircleAvatar(
                         radius: ScreenUtil().setWidth(50),
                         backgroundImage: const NetworkImage(
                           'https://content.imageresizer.com/images/memes/Huh-Dog-meme-2.jpg',
                         ),
                       ),
                       Positioned(
                         bottom: 0,
                         right: 0,
                         child: CircleAvatar(
                           radius: 15,
                           backgroundColor: Colors.grey[300],
                           child: const Icon(
                             Icons.camera_alt,
                             size: 16,
                             color: Colors.black,
                           ),
                         ),
                       ),
                     ],
                   ),
                 ),
               ],
             ),
             SizedBox(height: ScreenUtil().setHeight(55)),
             Padding(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   CustomText(
                     text: 'Princezz Madison Galabay',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                     fontWeight: FontWeight.bold,
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   Row(
                     children: [
                       CustomText(
                         text: '967',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomText(
                         text: 'Followers',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                         fontWeight: FontWeight.w100,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       Icon(
                         Icons.circle,
                         size: ScreenUtil().setSp(5),
                         color: Colors.grey,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       CustomText(
                         text: '340',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomText(
                         text: 'Following',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                         fontWeight: FontWeight.w100,
                       ),
                     ],
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   Row(
                     children: [
                       CustomButton(
                         buttonName: "Follow",
                         onPressed: () {
                         },
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomButton(
                         buttonName: "Message",
                         onPressed: () {
                         },
                         buttonType: 'outlined',
                       ),
                     ],
                   ),
                 ],
               ),
             ),
             SizedBox(height: ScreenUtil().setHeight(10)),
             TabBar(
               indicatorColor: fbDarkPrimary, 
               tabs: [
                 Tab(
                   child: CustomText(
                     text: 'Posts',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
                 Tab(
                   child: CustomText(
                     text: 'About',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
                 Tab(
                   child: CustomText(
                     text: 'Photos',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
               ],
             ),
             SizedBox(
               height: ScreenUtil().setHeight(2000),
               child: TabBarView(
                 children: [_posts(), _about(), _photos()],
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
 Widget _posts() {
   return Column(
     children: [
       PostCard(
         userName: 'Princezz Madison Galabay',
         postContent: 'Lamig d2.',
         date: 'Today at 12:30 PM',
         numOfLikes: 12,
       ),
       PostCard(
         userName: 'Princezz Madison Galabay',
         postContent: 'Gusto ko ng cheesestick.',
         date: 'Just Now',
         numOfLikes: 0,
       ),
       PostCard(
         userName: 'Princezz Madison Galabay',
         postContent: 'Galing',
         date: '2 days ago at 1:15 PM',
         numOfLikes: 950,
         postImage: 'https://tse4.mm.bing.net/th/id/OIP.oD7cr6XVjJO9T1WPk2mzZgHaHP?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
       ),
     ],
   );
 }
 Widget _about() {
   return Column(
     children: [
       CustomInfo(
         name: 'Works',
         post: 'Wala pa',
         description: '3rd yr pa lng ih',
          avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
       ),
       CustomInfo(
         name: 'Education',
         post: 'BSIT',
         description: 'National University',
         avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
       ),
       CustomInfo(
         name: 'Hobbies',
         post: 'Doom scrolling',
         description: 'Passionate in doom scrolling',
         avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Victor',
       ),
     ],
   );
 }
 Widget _photos() {
   return GridView.count(
     primary: false,
     padding: const EdgeInsets.all(20),
     crossAxisSpacing: 10,
     mainAxisSpacing: 10,
     crossAxisCount: 2,
     children: <Widget>[
       Image.network(
         'https://tse3.mm.bing.net/th/id/OIP.ItrIOFrdHPAPTdpxIq_wdQHaHd?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
         fit: BoxFit.cover,
       ),
       Container(
         padding: const EdgeInsets.all(8),
         color: Colors.teal[100],
         child: Image.network(
           'https://tse3.mm.bing.net/th/id/OIP.hqkFLfHR1o8iwCh5t-hlhQHaHo?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
           fit: BoxFit.cover,
         ),
       ),
       Container(
         padding: const EdgeInsets.all(8),
         color: Colors.teal[200],
         child: Image.network(
           'https://tse2.mm.bing.net/th/id/OIP.ljAvY8hlOB8_ZHwdRfRN1wAAAA?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
           fit: BoxFit.cover,
         ),
       ),
       Container(
         padding: const EdgeInsets.all(8),
         color: Colors.teal[300],
         child: Image.network(
           'https://tse3.mm.bing.net/th/id/OIP.9GNskaLAKcdoao0R-lJ7VAHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
           fit: BoxFit.cover,
         ),
       ),
     ],
   );
 }
}