import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/place_model.dart';
import '../models/event_model.dart';

class TripPlannerService {
  static const String _plannedPlacesKey = 'planned_places';
  static const String _plannedEventIdsKey = 'planned_event_ids';

  // --- Planned Places ---

  static Future<List<Place>> getPlannedPlaces() async {
    final prefs = await SharedPreferences.getInstance();
    final String? placesJson = prefs.getString(_plannedPlacesKey);
    
    if (placesJson == null) {
      return [];
    }

    try {
      Iterable l = json.decode(placesJson);
      return List<Place>.from(l.map((model) => Place.fromJson(model)));
    } catch (e) {
      print('Error parsing planned places: $e');
      return [];
    }
  }

  static Future<void> togglePlacePlan(Place place) async {
    final places = await getPlannedPlaces();
    final index = places.indexWhere((p) => p.id == place.id);

    if (index >= 0) {
      places.removeAt(index);
    } else {
      places.add(place);
    }

    await _savePlannedPlaces(places);
  }

  static Future<bool> isPlacePlanned(String placeId) async {
    final places = await getPlannedPlaces();
    return places.any((p) => p.id == placeId);
  }

  static Future<void> _savePlannedPlaces(List<Place> places) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(
      places.map((place) => place.toJson()).toList(),
    );
    await prefs.setString(_plannedPlacesKey, encodedData);
  }

  // --- Planned Events ---

  static Future<List<Event>> getPlannedEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? eventIds = prefs.getStringList(_plannedEventIdsKey);
    
    if (eventIds == null || eventIds.isEmpty) {
      return [];
    }

    // Filter local mock events by saved event IDs
    final allEvents = Event.mockEvents;
    return allEvents.where((event) => eventIds.contains(event.id)).toList();
  }

  static Future<void> toggleEventPlan(Event event) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> eventIds = prefs.getStringList(_plannedEventIdsKey) ?? [];

    if (eventIds.contains(event.id)) {
      eventIds.remove(event.id);
    } else {
      eventIds.add(event.id);
    }

    await prefs.setStringList(_plannedEventIdsKey, eventIds);
  }

  static Future<bool> isEventPlanned(String eventId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? eventIds = prefs.getStringList(_plannedEventIdsKey);
    return eventIds?.contains(eventId) ?? false;
  }
}
