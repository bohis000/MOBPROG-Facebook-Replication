# Lab Activity 1: Discussion
 
## Discussion Question:
Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not.
 
**Answer:**
To make the image dynamic, I updated the `NewsfeedCard` widget to accept a boolean variable called `hasImage` and a string for the `postImage`. Inside the `newsfeed_card.dart` file, I used an `if (hasImage)` statement before rendering the `Image.asset` widget. This ensures that the image area is only built and shown on the screen if `hasImage` is set to `true`. If it is false, the card adapts and displays only the text, preventing broken image icons and making the feed look clean.
 
 # Lab Activity 2: Social Media App Enhancements
 
## Project Name
**Fisbok**
 
## Discussion
 
**Laboratory Discussion: How I managed the posts and notifications efficiently.**
I managed the posts by creating a reusable `NewsfeedCard` widget. Instead of hardcoding every post, I passed dynamic data (like `userName`, `postContent`, `numOfLikes`, and `hasImage`) into the widget. This allowed me to easily create 7+ posts with different data. For the notifications, I used a `ListView` which helps with performance by only rendering the items visible on the screen.
 
**How I accomplished the Enhancements (Challenges & Solutions):**
1. **Dynamic AppBar & Bottom Nav:** I updated the AppBar to change titles based on the selected tab. I also added more icons to the Bottom Navigation Bar.
2. **The Chinese Text Bug (Major Challenge):** While running the app in my andorid phone, the bottom navigation icons suddenly appeared as Chinese characters (鑵, 楷, etc.). I discovered this was caused by my custom fonts (Klavika/Frutiger) overriding the default Flutter Material Icons. I fixed this by ensuring `uses-material-design: true` was properly indented in `pubspec.yaml`, running `flutter clean`, and removing the global font family from `main.dart`.
3. **Asset Not Found Error:** I had an issue where images were not loading because the file paths in `newsfeed_screen.dart` did not match the actual files in the `assets/images/` folder. I fixed this by correcting the file names and setting `hasImage: false` for posts that only needed a profile picture.

## Lab Activity 3: Profile Screen 
**Laboratory Discussion: How I integrated the widgets to another screen.**
I reused the `NewsfeedCard` from Lab 2 for the Posts tab to maintain consistency. For the About tab, I repurposed the notification widget into a new `CustomInfo` widget that accepts text descriptions and avatar images. The Photos tab was built using a `GridView.count` to display a gallery layout. I already have a ready profile screen in my bottom navigaiton I just linked `ProfileScreen` to my main.dart

**Challenges Encountered & How I Addressed Them:**
1. **Handling Different Image Sources:** A major challenge was handling both local assets (`AssetImage`) from Lab 2 and network images (`NetworkImage`) from the internet in the same widget. I addressed this by checking if the image string starts with 'http'. If it does, the widget uses a `NetworkImage`; otherwise, it uses an `AssetImage`.
2. **Fallback Handling (Enhancement 1):** I ensured that if an image link is empty or null, the app doesn't crash. Instead, it displays a generic grey person icon using a ternary operator (`? :`) as a fallback.