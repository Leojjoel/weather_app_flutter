import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skycast Weather App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  @override
  _WeatherHomePageState createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  String cityName = '';
  String temperature = '';
  String weatherDescription = '';
  String humidity = '';
  String windSpeed = '';
  String uvIndex = 'N/A'; // Placeholder for UV index
  String aqi = 'N/A'; // Placeholder for Air Quality Index
  TextEditingController cityController = TextEditingController();

  Future<void> getWeather(String city) async {
    String apiKey = 'YOUR_API_KEY_HERE'; // Replace with your actual API key
    String url;

    if (city.isEmpty) {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      url = 'https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey&units=metric';
    } else {
      url = 'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric';
    }

    var response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      var weatherData = jsonDecode(response.body);
      setState(() {
        temperature = weatherData['main']['temp'].toString();
        weatherDescription = weatherData['weather'][0]['description'];
        humidity = weatherData['main']['humidity'].toString();
        windSpeed = weatherData['wind']['speed'].toString();
        cityName = weatherData['name'];

        // Placeholder for UV index and AQI (requires additional API or data processing)
        uvIndex = '4 (Moderate)'; // Hardcoded for demonstration
        aqi = '50 (Good)'; // Hardcoded for demonstration
      });
    } else {
      setState(() {
        cityName = 'City not found!';
        temperature = '';
        weatherDescription = '';
      });
    }
  }

  void _showFeedbackForm() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Feedback'),
          content: TextField(
            decoration: InputDecoration(hintText: 'Enter your feedback here...'),
            maxLines: 5,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Submit'),
            ),
          ],
        );
      },
    );
  }

  void _showContactInfo() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Contact Us'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Phone: 1234567890'),
              Text('Email: skycast@hotmail.com'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showWeatherAlerts() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Weather Alerts'),
          content: Text('No current weather alerts.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showForecastEvents() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Forecast Events'),
          content: Text('No special events in the forecast at this time.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showFavorites() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Favorite Locations'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Feature coming soon!'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showSettings() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Settings'),
          content: Text('Temperature Unit: °C / °F\n\nNotifications: On/Off'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Skycast'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Text(
                'Skycast Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
            ),
            ListTile(
              title: Text('Weather Alerts'),
              onTap: _showWeatherAlerts,
            ),
            ListTile(
              title: Text('Forecast Events'),
              onTap: _showForecastEvents,
            ),
            ListTile(
              title: Text('Favorites'),
              onTap: _showFavorites,
            ),
            ListTile(
              title: Text('Settings'),
              onTap: _showSettings,
            ),
            ListTile(
              title: Text('Contact Us'),
              onTap: _showContactInfo,
            ),
            ListTile(
              title: Text('Feedback'),
              onTap: _showFeedbackForm,
            ),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue[100]!, Colors.blue[300]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SKYCAST',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white.withOpacity(0.7),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                getWeather(cityController.text);
              },
              child: Text('Get Weather'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                getWeather('');
              },
              child: Text('Get Current Location Weather'),
            ),
            SizedBox(height: 20),
            if (cityName.isNotEmpty) ...[
              Text(
                'Weather in $cityName',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                '$temperature°C',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
              ),
              Text(weatherDescription),
              Text('Humidity: $humidity%'),
              Text('Wind Speed: $windSpeed m/s'),
              Text('UV Index: $uvIndex'),
              Text('Air Quality Index (AQI): $aqi'),
            ],
          ],
        ),
      ),
    );
  }
}
