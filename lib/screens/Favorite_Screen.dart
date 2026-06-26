import 'package:flutter/material.dart';
import 'package:inspire_me/services/firestore_service.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final firestoreService _firestoreservices = firestoreService();
  List<Map<String, dynamic>> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _Loadfavorites();
  }
  Future<void> _Loadfavorites() async {
    setState(()=> _isLoading = true);
    _favorites = await _firestoreservices.getFavorites();
    setState(()=> _isLoading = false);
  }
  Future<void> _Removefavorite (String quoteText) async {
    await _firestoreservices.removeFavorites(quoteText);
    await _Loadfavorites();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Removed from favorites")));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Hero(
              tag: "favorite_icon",
              child: Text("Favorites")),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: _isLoading? const Center(child: CircularProgressIndicator(),): _favorites.isEmpty
            ? Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.blue.shade400, Colors.pink.shade300
                  ]
              )
          ),

          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(left: 140, top: 100),
                padding: EdgeInsets.only(right: 190),
                child: Column(
                  children: [
                    Icon(Icons.favorite_border, size: 100, color: Colors.red,),
                  ],
                ),
              ),
              Column(
                children: [
                  Text("No Favorites yet.", style: TextStyle(fontSize: 20, color: Colors.white, height: 17,fontWeight: FontWeight.bold, fontStyle: FontStyle.italic) ,)
                ],
              )
            ],
          ),
        ) : ListView.builder(
            itemCount: _favorites.length,
            itemBuilder: (context, index) {
              final quote = _favorites[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),

                ),
                child:
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.blue.shade300
                  ),
                  child: Column(

                    children: [
                      IconButton(onPressed: (){
                        _Removefavorite(quote['text']!);
                      }, icon: Icon(Icons.favorite)
                        , color: Colors.red,),
                      Text('"${quote['text']}"', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white, ), textAlign: TextAlign.center, ),
                    ],
                  ),
                ),
              );
            })
    );

  }
}
