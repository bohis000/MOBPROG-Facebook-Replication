# Lab Activity 1: Discussion
 
## Discussion Question:
Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not.
 
**Answer:**
For this lab, I enhanced the image area of the newsfeed card by replacing containers with Flutter's built-in Image.asset() widget. To make the card dynamic and reusable for different posts, I added variables for postImage and hasImage in the NewsfeedCard constructor. This allows the my app to check if a specific post has an image; if it does, it displays the image, and if it doesn't, it shows a clean grey placeholder box with an icon instead. I can easily reuse the same card design for multiple posts just by passing different image paths or setting the image flag to false.
 