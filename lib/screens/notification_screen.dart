import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:galabay_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
const NotificationScreen({super.key});

@override
State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

@override
Widget build(BuildContext context) {
return ListView( 
    children: [
      CustomInfo(
        description: 'Jose Matalo has a new post.', 
        post: 'Pacute lang', 
        name: 'Jose Matalo',
      ), 
      CustomInfo(
        description: 'Yung Boi sent you a friend request.', 
        name: 'Yung Boi',
      ),
      CustomInfo(
        description: 'Dinorobong Tubo has a new post.', 
        post: 'New dance steps tom', 
        name: 'Dinorobong Tubo',
      ),
      CustomInfo(
        description: 'People you may know', 
        name: 'Gilbert Valdez',
      ),
      CustomInfo(
        description: 'Julie Bee has a new post.', 
        post: 'For sale iPhone 18 Pro Macs 15000 pesos', 
        name: 'Julie Bee',
      ),
      CustomInfo(
        description: 'Romeo Catacut has a new post.', 
        post: 'Good morning good morning mga idol', 
        name: 'Romeo Catacut',
      ),
      CustomInfo(
        description: 'Taylor Sheesh has a new post.', 
        post: 'San pd kumanta', 
        name: 'Taylor Sheesh',
      ),
      CustomInfo(
        description: 'Daniel Saysar has a new post.', 
        post: 'New song out now! Check it out!', 
        name: 'Daniel Saysar',
      ),
      CustomInfo(
        description: 'People you may know', 
        name: 'Julie Bee',
      ),
      CustomInfo(
        description: 'Dinorobong Tubo sent you a friend request.',  
        name: 'Dinorobong Tubo',
      ),  
      CustomInfo(
        description: 'Taylor Sheesh sent you a friend request.', 
        name: 'Taylor Sheesh',
      ),
      CustomInfo(
        description: 'Lou Whit has a new post.', 
        post: 'Baka may nakakita po ng wallet...', 
        name: 'Lou Whit',
      ),
      CustomInfo(
        description: 'Gilbert Valdez has a new post.', 
        post: 'LF: trabaho yung maganda bigayan', 
        name: 'Gilbert Valdez',
      ),
      CustomInfo(
        description: 'People you may know', 
        name: 'Jose Matalo',
      ),
      CustomInfo(
        description: 'People you may know', 
        name: 'Lou Whit',
      ),
      CustomInfo(
        description: 'Jonel Lou sent you a friend request.', 
        name: 'Jonel Lou',
      ),
      CustomInfo(
        description: 'Jonel Lou has a new post.', 
        post: 'PM me gawin natin 15k ang 5k mo', 
        name: 'Jonel Lou',
      ),
      CustomInfo(
        description: 'Yung Boi has a new post.', 
        post: 'Pm niyo ko', 
        name: 'Yung Boi',
      ),
      CustomInfo(
        description: 'People you may know', 
        name: 'Daniel Saysar',
      ),
Divider(),
    ],
); 
}
}