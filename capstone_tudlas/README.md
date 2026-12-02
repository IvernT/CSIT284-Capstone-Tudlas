This project is called School Announcement Board.
Name: Ivern M. Tudlas
Workstation Number: 14

Project Discription
A Flutter mobile app where students can view school announcements and
an admin can post, edit, and delete them. Text-only posts, no images
or comments.
Core features: List of announcements, push notification on new post, admin can post (simple form) 
Cut for scope: Text-only posts, no images/comments


Week 2 Progress
Firebase Setup
Created a Firebase project and a Firestore database (test mode) and have integrated it on the app.

Full CRUD implementations and Admin Gate added:


## Features
- Welcome screen
- View announcements in real time (Cloud Firestore)
- Search announcements by title or message
- Admin mode (PIN protected) with a visible banner
- Post, edit, and delete announcements (full CRUD)
- Success and error messages for every admin action
- Confirmation dialog before deleting
- 10 seeded sample announcements

## Screens
| Screen | Purpose |
|---|---|
| Welcome | Landing page with a button to enter the app |
| Announcement List | Live list, search bar, admin controls |
| Announcement Detail | Full announcement, edit/delete for admin |
| Announcement Form | Create and edit announcements |

## Admin Access
Tap the lock icon on the list screen and enter PIN `1234`.
An "Admin Mode" banner appears and the app bar changes color.
Tap the unlocked icon to exit admin mode.

## Scope Decisions
- Text-only posts, no images or comments
- Hardcoded admin PIN instead of full authentication
- Cloud Firestore chosen over Realtime Database for structured data and easy sorting
