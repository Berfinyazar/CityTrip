import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/place_model.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_places';

  static Future<List<Place>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favoritesJson = prefs.getString(_favoritesKey);
    
    if (favoritesJson == null) {
      return [];
    }

    try {
      Iterable l = json.decode(favoritesJson);
      return List<Place>.from(l.map((model) => Place.fromJson(model)));
    } catch (e) {
      print('Error parsing favorites: $e');
      return [];
    }
  }

  static Future<void> toggleFavorite(Place place) async {
    final favorites = await getFavorites();
    final index = favorites.indexWhere((p) => p.id == place.id);

    if (index >= 0) {

      favorites.removeAt(index);
    } else {

      favorites.add(place);
    }

    await _saveFavorites(favorites);
  }

  static Future<bool> isFavorite(String placeId) async {
    final favorites = await getFavorites();
    return favorites.any((p) => p.id == placeId);
  }

  static Future<void> _saveFavorites(List<Place> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      favorites.map((place) => place.toJson()).toList(),
    );
    await prefs.setString(_favoritesKey, encodedData);
  }
}
