import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/historical_event.dart';

class WikipediaService {
  Future<List<HistoricalEvent>> getTodayEvents() async {
    final now = DateTime.now();

    final url = Uri.parse(
      'https://api.wikimedia.org/feed/v1/wikipedia/en/onthisday/events/${now.month}/${now.day}',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load events');
    }

    final data = jsonDecode(response.body);

    final events = (data['events'] as List)
        .map<HistoricalEvent>(
          (event) => HistoricalEvent.fromJson(event),
    )
        .toList();

    return events;
  }
}