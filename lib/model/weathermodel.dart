class Weather {
  final String cityname;
  final double temperature;

  final int pressure;
  final int humidity;
  final double speed;

  final int sunrise;
  final int sunset;
  final String description;

  Weather({
    required this.cityname,
    required this.temperature,
    required this.pressure,
    required this.humidity,
    required this.speed,
    required this.sunrise,
    required this.sunset,
    required this.description,
  });
  factory Weather.fromjson(Map<String, dynamic> json) {
    return Weather(
      cityname: (json['name'] as String?) ?? '',
      temperature: (json['main']['temp'] as num).toDouble(),
      pressure: (json['main']['pressure'] as num).toInt(),
      humidity: (json['main']['humidity'] as num).toInt(),
      speed: (json['wind']['speed'] as num).toDouble(),

      sunrise: (json['sys']['sunrise'] as num).toInt(),
      sunset: (json['sys']['sunset'] as num).toInt(),

      description:
          (json['weather'] as List).isNotEmpty
              ? (json['weather'][0]['description'] as String)
              : '',
    );
  }
}
