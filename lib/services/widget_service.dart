import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/historical_event.dart';

class WidgetService {
  static const String _factKey = 'fact_of_day';
  static const String _factListKey = 'facts_today';
  static const MethodChannel _channel = MethodChannel('com.example.someday_on_this_day/widget');

  // Save the "featured" fact to widget storage
  static Future<void> saveFeaturedFact(HistoricalEvent fact) async {
    final prefs = await SharedPreferences.getInstance();
    final factJson = jsonEncode({
      'year': fact.year,
      'description': fact.description,
    });
    await prefs.setString(_factKey, factJson);
  }

  // Save all facts for today
  static Future<void> saveTodaysFacts(List<HistoricalEvent> facts) async {
    final prefs = await SharedPreferences.getInstance();
    final factsJson = jsonEncode(
      facts.map((f) => {'year': f.year, 'description': f.description}).toList(),
    );
    await prefs.setString(_factListKey, factsJson);
  }

  static Future<bool?> saveNativeWidgetData({required String factsJson}) {
    return _channel.invokeMethod<bool>('saveWidgetData', {
      'factsToday': factsJson,
    });
  }

  // Get the featured fact from storage
  static Future<HistoricalEvent?> getFeaturedFact() async {
    final prefs = await SharedPreferences.getInstance();
    final factJson = prefs.getString(_factKey);
    if (factJson == null) return null;

    try {
      final data = jsonDecode(factJson) as Map<String, dynamic>;
      return HistoricalEvent(
        year: data['year'],
        description: data['description'],
      );
    } catch (e) {
      return null;
    }
  }

  // Get all facts from storage
  static Future<List<HistoricalEvent>> getTodaysFacts() async {
    final prefs = await SharedPreferences.getInstance();
    final factsJson = prefs.getString(_factListKey);
    if (factsJson == null) return [];

    try {
      final data = jsonDecode(factsJson) as List;
      return data.map<HistoricalEvent>((f) {
        return HistoricalEvent(
          year: f['year'],
          description: f['description'],
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }
}
