import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/weather_api.dart';
import '../models/weather_models.dart';
import '../widgets/forecast_tile.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _cityCtrl = TextEditingController(text: 'Ljubljana');
  final _api = WeatherApi();
  CurrentWeather? _current;
  List<ForecastEntry> _forecast = [];
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; _current = null; _forecast = []; });
    try {
      final city = _cityCtrl.text.trim();
      final current = await _api.currentByCity(city, units: 'metric', lang: 'en');
      final forecast = await _api.forecastByCity(city, units: 'metric', lang: 'en');
      if (!mounted) return;
      setState(() { _current = current; _forecast = forecast; });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Map<String, List<ForecastEntry>> _groupByDay(List<ForecastEntry> items) {
    final map = <String, List<ForecastEntry>>{};
    for (final e in items) {
      final k = e.dayLabel;
      map.putIfAbsent(k, () => []).add(e);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityCtrl,
                    decoration: const InputDecoration(
                      labelText: 'City',
                      prefixIcon: Icon(Icons.location_city),
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _load(),
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton.icon(
                  onPressed: _loading ? null : _load,
                  icon: const Icon(Icons.search),
                  label: const Text('Find'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            if (_loading) const LinearProgressIndicator(),

            if (_error != null) ...[
              const SizedBox(height: 8),
              Text('Error: $_error', style: TextStyle(color: cs.error)),
            ],

            if (_current != null) ...[
              Card(
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image.network(_current!.iconUrl, width: 72, height: 72),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_current!.city, style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 4),
                          Text(_current!.description),
                          const SizedBox(height: 8),
                          Text('${_current!.temp.toStringAsFixed(0)}°C',
                              style: Theme.of(context).textTheme.headlineMedium),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('Forecast (next days)', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
            ],

            ..._groupByDay(_forecast).entries.map((kv) {
              final day = kv.key;
              final items = kv.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  title: Text(day),
                  children: items.map((e) => ForecastTile(entry: e)).toList(),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
