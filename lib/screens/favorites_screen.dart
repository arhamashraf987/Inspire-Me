import 'package:flutter/material.dart';
import 'package:inspire_me/models/quote.dart';
class FavoritesScreen extends StatelessWidget {
  final List<String> favorites;

  const FavoritesScreen({super.key,  this.favorites = const []});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: favorites.isEmpty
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
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final quote = favorites[index];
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

                    }, icon: Icon(Icons.favorite)
                      , color: Colors.red,),
                    Text('"${quote}"', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.white, ), textAlign: TextAlign.center, ),
                  ],
                ),
              ),
            );
          })
    );

  }
}
