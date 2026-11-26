# Lab Activity 1: Discussion
 
## Discussion Question:
Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not.
 
**Answer:**
To make the image dynamic, I updated the `NewsfeedCard` widget to accept a boolean variable called `hasImage` and a string for the `postImage`. Inside the `newsfeed_card.dart` file, I used an `if (hasImage)` statement before rendering the `Image.asset` widget. This ensures that the image area is only built and shown on the screen if `hasImage` is set to `true`. If it is false, the card adapts and displays only the text, preventing broken image icons and making the feed look clean.
 