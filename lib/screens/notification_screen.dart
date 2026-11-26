import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:galabay_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
const NotificationScreen({super.key});

@override
State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

@override
Widget build(BuildContext context) {
return Container( 
  color: Colors.white,
  width: ScreenUtil().screenWidth,
  child: Column( 
    children: [
      NotificationWidget(
        description: 'Julie Bee liked your post.', 
        post: 'Pacute lang', 
        name: 'Jose Matalo',
), 
Divider(),
    ],
),
); 
}
}