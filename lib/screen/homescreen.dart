import 'package:flutter/material.dart';
import 'package:weatherapi/model/weathermodel.dart';
import 'package:weatherapi/screen/widget/weathercard.dart';
import 'package:weatherapi/services/weatherservices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final Weatherservices _weatherservices = Weatherservices();
  final TextEditingController _controller = TextEditingController();
  bool _isloading = false;
  Weather? _weather;
  void _getWeather() async {
    setState(() {
      _isloading = true;
    });
    try {
      final weather = await _weatherservices.fetchWeather(_controller.text);

      if (!mounted) return;
      setState(() {
        _weather = weather;
        _isloading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isloading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('error fetching data')));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient:
              _weather != null &&
                      _weather!.description.toLowerCase().contains('rain')
                  ? LinearGradient(
                    colors: [Colors.grey, Colors.blueGrey],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                  : _weather != null &&
                      _weather!.description.toLowerCase().contains('clear')
                  ? LinearGradient(
                    colors: [Colors.orangeAccent, Colors.cyan],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                  : LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 130, 139, 239),
                      Colors.lightBlueAccent,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(height: 35),
                Text(
                  'weather app',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                SizedBox(height: 25),
                TextField(
                  controller: _controller,
                  style: TextStyle(color: const Color.fromARGB(255, 46, 44, 44)),
                  decoration: InputDecoration(
                    hintText: "Enter city",
                    hintStyle: TextStyle(
                      color: const Color.fromARGB(179, 39, 36, 36),
                    ),
                    filled: true,
                    fillColor: const Color.fromARGB(147, 255, 255, 255),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: _getWeather,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 171, 202, 227),
                    ),
                    child: Text(
                      'Get weather',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 29),
                if (_isloading)
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                if (_weather != null) WidgetCard(weather: _weather!),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
