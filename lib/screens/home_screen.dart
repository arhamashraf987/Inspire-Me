import 'dart:math';
import 'package:inspire_me/data/quotes.dart';
import 'package:inspire_me/models/quote.dart';
import 'package:flutter/material.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:inspire_me/services/favorites_service.dart';
import 'package:inspire_me/screens/favorites_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final favoriteService _favoritedata = favoriteService();
  void setfav() async {
    List<String> favorites = await _favoritedata.getfav();
    if(_currentQuote!.isfavorite) {
      favorites.add(_currentQuote!.text);
    } else {
      favorites.remove(_currentQuote!.text);
    }
    await _favoritedata.setfav(favorites);
  }


   late AudioPlayer audioPlayer;
  Quote? _currentQuote;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    playsound();
    _getrandomQuote();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  void playsound() async {
    try {
      await audioPlayer.setAsset("assets/sounds/chime2.mp3");
      await audioPlayer.play();
    } catch (e) {
      print("Error in audio");
    }
  }

  void _getrandomQuote() {
    setState(() {
      _currentQuote = allQuotes[_random.nextInt(allQuotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final isDark = themeProvider.isDarkMode;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: isDark
                    ? [Colors.grey.shade900, Colors.black]
                    : [Colors.blue.shade400, Colors.pink.shade300],
              ),
            ),
            child: Column(
              children: [
                SafeArea(
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 10),
                        child: ElevatedButton(onPressed: () async {
                          List<String> favorites = await _favoritedata.getfav();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FavoritesScreen(favorites: favorites),
                            ),
                          );
                        },
                            child:Text("Favorites")
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 175),
                        child: IconButton(
                          onPressed: () {
                            themeProvider.toggleTheme();
                          },
                          icon: Icon(
                            isDark ? Icons.light_mode : Icons.dark_mode,
                            size: 45,
                            color: Colors.white,
                          ),
                        ),
                      ),

                    ],
                    
                  ),
                  
                ),
                Container(
                  margin: EdgeInsets.only(top: 200),
                  child: Column(
                  children: [
                    IconButton(onPressed: () {
                      setState(() {
                        _currentQuote!.isfavorite = !_currentQuote!.isfavorite;
                      });
                      setfav();
                    },
                    icon: Icon( _currentQuote!.isfavorite == true?
                        Icons.favorite: Icons.favorite_border),
                    color: Colors.red,)
                  ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 20, left: 17, right: 17),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.02),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _currentQuote != null
                        ? Column(
                      key: ValueKey(_currentQuote),
                      children: [
                        Column(
                          children: [
                            Text(
                              '"${_currentQuote!.text}"',
                              style: TextStyle(
                                color: isDark ? Colors.white70 : Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              "- ${_currentQuote!.author}",
                              style: TextStyle(
                                color: isDark ? Colors.white54 : Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                                height: 4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    )
                        : Center(
                      child: CircularProgressIndicator(
                        color: isDark ? Colors.white70 : Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        _getrandomQuote();
                        playsound();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? Colors.grey.shade800 : Colors.white,
                        foregroundColor: isDark ? Colors.white : Colors.black,
                        elevation: 8,
                      ),
                      child: Text(
                        "Inspire me✨",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}