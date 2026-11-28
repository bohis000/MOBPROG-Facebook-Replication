import 'package:flutter/material.dart';
import 'package:galabay_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Julie Bee',
          postContent: 'For sale iPhone 18 Pro Macs 15000 pesos',
          date: '2 hours ago',
          numOfLikes: 67,
          hasImage: true,
          profileImage: 'assets/images/jbee_profile.jpg',
          postImage: 'assets/images/iphone_18nt.jpg',
        ),
        NewsfeedCard(
          userName: 'Jose Matalo',
          postContent: 'Pacute langs',
          date: 'November 21, 2026',
          numOfLikes: 125,
          hasImage: true,
          profileImage: 'assets/images/jmanalo_profile.jpg',
          postImage: 'assets/images/jmatalo_pic.jpg',
        ),
      ],
    );
  }
}