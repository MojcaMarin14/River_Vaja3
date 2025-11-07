import 'package:flutter/material.dart';
import '../models/weather_models.dart';

class ForecastTile extends StatelessWidget {
  final ForecastEntry entry;
  const ForecastTile({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(entry.iconUrl, width: 40, height: 40),
      title: Text('${entry.dayLabel} • ${entry.hourLabel}'),
      subtitle: Text(entry.description),
      trailing: Text('${entry.temp.toStringAsFixed(0)}°'),
    );
  }
}
