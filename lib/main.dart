import 'dart:convert';
import 'package:flutter/material.dart';
import 'models/historical_event.dart';
import 'services/fact_service.dart';
import 'services/widget_service.dart';
import 'app_info.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final events = await FactService().getTodayEvents();

  // Save facts to widget storage. The widget reads these values directly
  // from SharedPreferences when it updates.
  if (events.isNotEmpty) {
    await WidgetService.saveFeaturedFact(events[0]);
    await WidgetService.saveTodaysFacts(events);

    final factsJson = jsonEncode(
      events
          .map((event) => {'year': event.year, 'description': event.description})
          .toList(),
    );
    await WidgetService.saveNativeWidgetData(
      factsJson: factsJson,
    );
  }

  runApp(SomedayApp(events: events));
}

class SomedayApp extends StatefulWidget {
  const SomedayApp({super.key, this.events});

  final List<HistoricalEvent>? events;

  @override
  State<SomedayApp> createState() => _SomedayAppState();
}

class _SomedayAppState extends State<SomedayApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
      ),
      themeMode: _themeMode,
      home: HomePage(
        events: widget.events,
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key, this.events, required this.themeMode, required this.onToggleTheme});

  final List<HistoricalEvent>? events;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final items = events ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Someday On This Day'),
        actions: [
          IconButton(
            icon: Icon(themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode),
            onPressed: onToggleTheme,
            tooltip: 'Toggle theme',
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: appName,
                applicationVersion: appVersion,
                applicationIcon: const FlutterLogo(),
                children: [
                  const SizedBox(height: 8),
                  const Text(appDescription),
                ],
              );
            },
            tooltip: 'About',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${now.day}/${now.month}",
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              "On this day in history",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '${items.length} fact${items.length == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),

            Expanded(
              child: items.isEmpty
                  ? const Center(child: Text('No events available for today.'))
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final event = items[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            leading: CircleAvatar(
                              child: Text(event.year.toString()),
                            ),
                            title: Text(
                              event.description,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            onTap: () {
                              showDialog<void>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text(event.year.toString()),
                                  content: Text(event.description),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}