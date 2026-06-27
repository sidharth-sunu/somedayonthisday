class HistoricalEvent {
  final int year;
  final String description;

  const HistoricalEvent({
    required this.year,
    required this.description,
  });

  factory HistoricalEvent.fromJson(Map<String, dynamic> json) {
    return HistoricalEvent(
      year: json['year'],
      description: json['text'],
    );
  }
}