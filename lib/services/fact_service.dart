import '../models/historical_event.dart';
import '../data/hardcoded_events.dart';

class FactService {
  Future<List<HistoricalEvent>> getTodayEvents([DateTime? date]) async {
    final now = date ?? DateTime.now();
    final key = '${now.month}-${now.day}';

    final events = hardcodedEvents[key];

    // Return an empty list rather than null
    return events ?? <HistoricalEvent>[];
  }
}
