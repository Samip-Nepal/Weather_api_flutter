import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:weatherapi/model/weathermodel.dart';

class WidgetCard extends StatelessWidget {
  final Weather weather;
  const WidgetCard({super.key, required this.weather});

  String fomatdate(int timestemp) {
    final date = DateTime.fromMillisecondsSinceEpoch(
      (timestemp * 1000).toInt(),
    );
    return DateFormat('hh mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          height: 450,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(161, 255, 255, 255),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Lottie.asset(
              weather.description.toLowerCase().contains('rain')
                  ? 'assets/rain.json'
                  : weather.description.toLowerCase().contains('clear')
                  ? 'assets/sunny.json'
                  : weather.description.toLowerCase().contains('snow')
                  ? 'assets/snowfall.json'
                  : 'assets/cloudy.json',
              height: 150,
              width: 150,
            ),
            Text(
              weather.cityname,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 20),
            Text(
              '${weather.temperature.toStringAsFixed(1)}°C',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 20),
            Text(
              weather.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Humidity:${weather.humidity}%',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  'Speed:${weather.speed}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Icon(Icons.wb_sunny, color: Colors.white),
                    Text(
                      'sunrise:${fomatdate(weather.sunrise)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.wb_sunny, color: Colors.black),
                    Text(
                      'sunset:${fomatdate(weather.sunset)}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
