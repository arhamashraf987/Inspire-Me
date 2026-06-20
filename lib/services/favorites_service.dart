import 'package:shared_preferences/shared_preferences.dart';
class favoriteService {
  Future<void> setfav(List<String> favorites) async{
    final data = await SharedPreferences.getInstance();
    await data.setStringList("favorites", favorites);
  }

  Future<List<String>> getfav() async {
    final data = await SharedPreferences.getInstance();
    return data.getStringList("favorites") ?? [];
  }
}