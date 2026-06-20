import 'package:flutter/material.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:inspire_me/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:inspire_me/screens/favorites_screen.dart';

void main() {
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
            home: const HomeScreen(),
          routes: {
            '/FavoritesScreen': (context) => FavoritesScreen(),
          } ,
        );
      },
    );
  }
}