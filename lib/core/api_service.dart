import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';
import 'package:flutter/foundation.dart';

class ApiService {

  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:5071/api';
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      // 10.0.2.2 is for Android Emulator
      // If testing on a physical Android device over Wi-Fi, change this to your PC's IP: http://172.29.53.101:5071/api
      return 'http://10.0.2.2:5071/api';
    }
    return 'http://localhost:5071/api';
  }

  static Future<List<Place>> getPlaces() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/Places')).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Place.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load places: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }


  static Future<Map<String, double>?> searchLocation(String query) async {
    try {
      final url = Uri.parse('https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=1');
      final response = await http.get(url, headers: {'User-Agent': 'CityTripApp/1.0'});

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        if (data.isNotEmpty) {
          return {
            'lat': double.parse(data[0]['lat'].toString()),
            'lng': double.parse(data[0]['lon'].toString()),
          };
        }
      }
    } catch (e) {
      print('Error geocoding location: $e');
    }
    return null;
  }

  static Future<Place?> getPlaceById(String id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/places/$id'));

      if (response.statusCode == 200) {
        return Place.fromJson(json.decode(response.body));
      } else {
        return null;
      }
    } catch (e) {
      print('Error fetching place by id: $e');
      return null;
    }
  }
}
