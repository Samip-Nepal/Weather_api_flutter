import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weatherapi/model/weathermodel.dart';

class Weatherservices {
  final String apikey = '245cb60bd0e2f10be11ca54469718b3c';
  Future<Weather> fetchWeather(String cityname) async {
    final url = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': cityname.trim(),
      'appid': apikey,
      'units': 'metric',
    });
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return Weather.fromjson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load data');
    }
  }
}
