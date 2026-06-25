
✨ InspireMe – Daily Motivation App
A beautiful Flutter app that delivers random motivational quotes with animations, themes, sound effects, and a favorites system.

📱 App Summary
InspireMe is a daily motivation app that displays random inspirational quotes with an engaging user experience. The app features smooth animations, day/night theme switching, sound effects on quote refresh, and the ability to save favorite quotes locally.

✅ Features Implemented
Feature	Status
Home Screen with centered quote	✅ Done
"Inspire Me" button with random quote	✅ Done
Fade/Slide animation on quote change	✅ Done
Sound effect on button press	✅ Done
20+ local quotes	✅ Done
Day/Night theme switcher	✅ Done
Favorite quotes with heart icon	✅ Done
Favorites screen to view saved quotes	✅ Done
SharedPreferences for local persistence	✅ Done
🎯 Bonus Features Added
Bonus	Status
Provider for state management	✅ Done
Theme transition animation	✅ Done
🚀 How to Run the App
Prerequisites
Flutter SDK (3.29.2 or higher)

Android Studio / VS Code

Android device or emulator (API 23+)

Steps
Clone the repository

bash
git clone https://github.com/yourusername/inspire_me.git
cd inspire_me
Get dependencies

bash
flutter pub get
Run the app

bash
flutter run
Project Structure
text
inspire_me/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── data/
│   │   └── quotes.dart           # 20+ motivational quotes
│   ├── models/
│   │   └── quote.dart            # Quote model class
│   ├── providers/
│   │   └── theme_provider.dart   # Theme state management
│   ├── screens/
│   │   ├── home_screen.dart      # Main screen
│   │   └── favorites_screen.dart # Favorites screen
│   └── services/
│       └── favorite_service.dart # SharedPreferences service
├── assets/
│   └── sounds/
│       └── chime2.mp3            # Sound effect
└── pubspec.yaml

Tech Stack
Technology	Purpose
Flutter	UI Framework
Provider	State Management
Just Audio	Sound effects
SharedPreferences	Local data persistence
AnimatedSwitcher	Quote animations
ThemeData	Dark/Light themes
 Firebase (Not Implemented)
I attempted to implement Firebase services (Firestore, Authentication, Analytics, Crashlytics) but encountered technical difficulties during setup. As I'm still learning Flutter and Firebase integration, I chose to focus on delivering a fully functional local version of the app rather than a broken cloud version.

What I learned:

Firebase setup requires careful configuration of google-services.json

Gradle version conflicts are common and require troubleshooting

Proper version matching is critical for Firebase dependencies

Future improvements:

Firebase Authentication for user accounts

Firestore for cloud storage of favorites

Firebase Analytics for tracking usage

Share quotes via share_plus package

Future Enhancements:
Firebase Authentication integration

Cloud backup of favorites via Firestore

Share quotes using share_plus

Hero animation for navigation

More sound effect options

Quote categories
<img width="576" height="1280" alt="Home screen" src="https://github.com/user-attachments/assets/491b2f27-7c71-48d4-98ce-90626b612016" />
<img width="576" height="1280" alt="favorites list" src="https://github.com/user-attachments/assets/24b5f0fe-65ef-4661-b9fa-d94806e5721b" />
<img width="576" height="1280" alt="Dark Mode" src="https://github.com/user-attachments/assets/b1c87a3d-bbf0-4346-ae32-f724c77abe3e" />


 Created By
Arham Ashraf

📄 License
This project was created as part of a Flutter internship task.
