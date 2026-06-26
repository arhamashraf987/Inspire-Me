import 'dart:math';
import 'package:inspire_me/data/quotes.dart';
import 'package:inspire_me/models/quote.dart';
import 'package:flutter/material.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:inspire_me/services/favorites_service.dart';
import 'package:inspire_me/screens/Favorite_Screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import 'package:inspire_me/services/firestore_service.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final firestoreService _firestoreservice = firestoreService();
  final favoriteService _favoritedata = favoriteService();
  List<Quote> _allQuotes = [];
  bool _isLoading = true;
  Future<void> _loadQuotefromfirestore () async{
    setState(()=>_isLoading=true);
    _allQuotes = await _firestoreservice.allquotes();
    if(_allQuotes.isEmpty) {
      _allQuotes = allQuotes;
      uploadallquotes();
    }
    setState(()=> _isLoading=false);
    _getrandomQuote();
  }
  Future<void> uploadallquotes ()async {
    for(var quote in allQuotes){
      await _firestoreservice.addquote(quote.text, quote.author);
    }
  }
  void SignOut() async {
    await FirebaseAuth.instance.signOut();
  }
  void setfav() async {
    if(_currentQuote==null) {
      return;
    }
    try {
      if(_currentQuote!.isfavorite) {
        await _firestoreservice.addtoFavorites(_currentQuote!.text, _currentQuote!.author);
      } else {
        await _firestoreservice.removeFavorites(_currentQuote!.text);
      }
    } catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }


   late AudioPlayer audioPlayer;
  Quote? _currentQuote;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    playsound();
    _allQuotes = allQuotes;
    try {
      _loadQuotefromfirestore();
    } catch(e) {
      print("data not loaded");
    }
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }
  void upload() async {
    try{
    for (var quote in allQuotes){
      await _firestoreservice.addquote(quote.text, quote.author);
    }
  } catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Quotes not uploaded, check internet")));
    }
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
      if(_allQuotes.isNotEmpty) {
        _currentQuote = _allQuotes[_random.nextInt(_allQuotes.length)];
      }
    });

  }
  void _sharequote() {
    if(_currentQuote!=null) {
      Share.share('"${_currentQuote!.text}"-${_currentQuote!.author}',
      subject: "Inspirational Quote");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final isDark = themeProvider.isDarkMode;

        return Scaffold(
          body:_isLoading? Center(child: CircularProgressIndicator(),) : Container(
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
                        child: Hero(
                          tag: "favorite_icon",
                          child: ElevatedButton(onPressed: () async {
                            List<String> favorites = await _favoritedata.getfav();
                            Navigator.pushReplacementNamed(context, "/FavoritesScreen");
                          },
                              child:Text("Favorites")
                          ),
                        ),
                      ), Container(
                          margin: EdgeInsets.only(left: 40),
                          child: ElevatedButton(onPressed: SignOut, child: Text("Logout"))),
                      Container(
                        margin: EdgeInsets.only(left: 40),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                  children: [IconButton(onPressed: _sharequote,
                      icon: Icon(Icons.share), color: Colors.white,),
                    IconButton(onPressed: () {
                      if(_currentQuote!=null) {
                        setState(() {
                          _currentQuote!.isfavorite =
                          !_currentQuote!.isfavorite;
                        });
                      }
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