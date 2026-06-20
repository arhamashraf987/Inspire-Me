import 'dart:convert';

class Quote {
  final String text;
  final String author;
  bool isfavorite;
  Quote (
  {
    required this.text,
    required this.author,
    this.isfavorite = false
}
      );
  Map<String, dynamic> toJson() => {
    'text' : text,
    'author' : author,
    'isfavorite': isfavorite,
  };
  factory Quote.fromJson(Map<String, dynamic> json) => Quote(
    text: json['text'],
    author: json['author'],
    isfavorite: json['isfavorite']?? false,

  );
}