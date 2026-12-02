import 'package:flutter/material.dart';
import 'package:galabay_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard (
          userName: 'Julie Bee',
          postContent: 'For sale iPhone 18 Pro Macs 15000 pesos',
          date: '2 hours ago',
          numOfLikes: 67,
          hasImage: true,
          profileImage: 'assets/images/jbee_profile.jpg',
          postImage: 'assets/images/iphone_18nt.jpg',
        ),
        PostCard(
          userName: 'Jose Matalo',
          postContent: 'Pacute langs',
          date: 'November 21, 2026',
          numOfLikes: 125,
          hasImage: true,
          profileImage: 'assets/images/jmanalo_profile.jpg',
          postImage: 'assets/images/jmatalo_pic.jpg',
        ),
        PostCard(
          userName: 'Romeo Catacut',
          postContent: 'Good morning good morning mga idol',
          date: 'November 27, 2026',
          numOfLikes: 1234,
          hasImage: false,
          profileImage: 'assets/images/rcatac_profile.jpeg',
        ),
        PostCard(
          userName: 'Jonel Lou',
          postContent: 'PM me gawin natin 15k ang 5k mo',
          date: 'November 25, 2026',
          numOfLikes: 1,
          hasImage: false,
          profileImage: 'assets/images/jonell_profile.jpeg',
        ),
        PostCard(
          userName: 'Lou Whit',
          postContent: 'Baka may nakakita po ng wallet ko, ito po itsura',
          date: 'November 27, 2026',
          numOfLikes: 32,
          hasImage: true,
          profileImage: 'assets/images/louwhit_profile.jpg',
          postImage: 'assets/images/louwhit_post.jpg',
        ),
        PostCard(
          userName: 'Gilbert Valdez',
          postContent: 'LF: trabaho yung maganda bigayan',
          date: 'November 27, 2026',
          numOfLikes: 2,
          hasImage: false,
          profileImage: 'assets/images/gvaldez_profile.jpeg',
        ),
        PostCard(
          userName: 'Daniel Saysar',
          postContent: 'New song out now! Check it out!',
          date: 'November 27, 2026',
          numOfLikes: 23435,
          hasImage: true,
          profileImage: 'assets/images/dsaysar_profile.png',
          postImage: 'assets/images/dsaysar_post.jpeg',
        ),
        PostCard(
          userName: 'Taylor Sheesh',
          postContent: 'San pd kumanta',
          date: 'November 26, 2026',
          numOfLikes: 23145,
          hasImage: false,
          profileImage: 'assets/images/taylors_prof',
        ),
        PostCard(
          userName: 'Dinorobong Tubo',
          postContent: 'New dance steps tom',
          date: 'November 25, 2026',
          numOfLikes: 6535,
          hasImage: true,
          profileImage: 'assets/images/dtubo_profile.webp',
          postImage: 'assets/images/dtubo_post.webp',
        ),
        PostCard(
          userName: 'Yung Boi',
          postContent: 'Pm niyo ko',
          date: 'November 23, 2026',
          numOfLikes: 0,
          hasImage: false,
          profileImage: 'assets/images/yungb_prof.jpg',  
        ),
      ],
    );
  }
}