import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:inspire_me/data/quotes.dart';
import '../models/quote.dart';

class firestoreService  {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String? get UserId => _auth.currentUser?.uid;
  CollectionReference get _quotesCollection {
    return _firestore.collection('quotes');
  }
  CollectionReference get _favoritequotes {
    if (UserId==null) {throw Exception("User notlogged in");}
      return _firestore.collection('users').doc(UserId).collection('favorites');
  }
  Future<void> addquote(String text, String author) async {
    if(UserId==null){
      throw Exception("Not LoggedIn");
    }
    try {
      await _quotesCollection.add({
        'text': text,
        'author': author,
        'Created at': FieldValue.serverTimestamp()
      });
    } catch(e) {
      print('$e');
    }

  }
  Future<List<Quote>> allquotes () async {
    if(UserId==null) {
      print("Cannot get allquotes");
    }
    QuerySnapshot snapshot = await _quotesCollection.orderBy('Created at', descending: true).get();
    List<Quote> data = snapshot.docs.map((doc) {
      Map<String, dynamic> alldta = doc.data() as Map<String, dynamic>;
      return Quote(
          text: alldta['text']?? " Unkown",
          author: alldta['author']?? "Unknown",
          isfavorite: false
      );
    }).toList();
    return data;
    return allquotes();
  }
Future<void> addtoFavorites(String quotetext, String author) async {
    if(UserId==null) {
      throw Exception("User not logged In");
    }
    try{
      QuerySnapshot snapshot = await _favoritequotes.where('Text', isEqualTo: quotetext).get();
      if(snapshot.docs.isNotEmpty){
        print("Quote already saved");
      }
      await _favoritequotes.add({
        'text': quotetext,
          'author': author,
        'added at': FieldValue.serverTimestamp()
      } );
    } catch(e) {
      print("Cannot added to favorites: $e");
    }
}
  Future<void> removeFavorites(String quotetext) async{
    if (UserId==null) {
      print("User not Logged In");
    }
    try {
      QuerySnapshot snapshot = await _favoritequotes.where('text', isEqualTo: quotetext).get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } catch(e) {
      print("Cannot remove favorite: $e");
    }
  }
Future<List<Map<String, dynamic>>> getFavorites() async {
    if (UserId==null) {
      return [];
    }
    try{
      QuerySnapshot snapshot = await _favoritequotes.orderBy('added at', descending: true).get();
      List<Map<String, dynamic>> favorites = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data()as Map<String, dynamic>;
        return {
          'text' : data['text']?? '',
          'author' : data['author']?? 'Unkown',
        };
      }).toList();
      return favorites;
    } catch(e) {
      print("Cannot get Favorites: $e");
      return [];
    }
}
 Future<bool> isFavorite(String quoteText) async{
    if(UserId == null){
      return false;
    }
    QuerySnapshot snapshot = await _favoritequotes.where('text', isEqualTo: quoteText).get();
    return snapshot.docs.isNotEmpty;
 }
  }
