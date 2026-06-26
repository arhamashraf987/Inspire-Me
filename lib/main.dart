import 'package:flutter/material.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:inspire_me/screens/auth_screen.dart';
import 'package:inspire_me/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:inspire_me/screens/Favorite_Screen.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: "Inspire me",
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: StreamBuilder<User?>(
                stream: FirebaseAuth.instance.authStateChanges(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.active) {
                    if(snapshot.data == null) {
                      return authsc();
                    }
                    return HomeScreen();
                  }
                  return Scaffold(body: Center(child: CircularProgressIndicator(),),);
                }),
          routes: {
            '/FavoritesScreen': (context) => FavoriteScreen(),
          },
        );
      },
    );
  }
}