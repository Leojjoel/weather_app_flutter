import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'dart:math';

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
  String uvIndex = 'N/A';
  String aqi = 'N/A';
  TextEditingController cityController = TextEditingController();
  String quote = '';

  // A list of quotes to display
  final List<String> quotes = [
    "The sun always shines above the clouds.",
    "Weather is a great metaphor for life - sometimes it's good, sometimes it's bad, and there's nothing much you can do about it.",
    "No weather is bad weather; it's the experience that counts.",
    "Every storm runs out of rain.",
    "Life isn't about waiting for the storm to pass; it's about learning to dance in the rain.",
  ];

  @override
  void initState() {
    super.initState();
    // Get a random quote on startup
    quote = getRandomQuote();
  }

  String getRandomQuote() {
    return quotes[Random().nextInt(quotes.length)];
  }

  Future<void> getWeather(String city) async {
    String apiKey = '93b60ff64176a2c96eb00e56dfd1d636'; // Replace with your actual API key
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
        cityName = weatherData['name'];
        temperature = weatherData['main']['temp'].toString();
        weatherDescription = weatherData['weather'][0]['description'];
        humidity = weatherData['main']['humidity'].toString();
        windSpeed = weatherData['wind']['speed'].toString();
        uvIndex = '4 (Moderate)';
        aqi = '50 (Good)';
        // Update the quote when fetching new weather data
        quote = getRandomQuote();
      });
    } else {
      setState(() {
        cityName = 'City not found!';
        temperature = '';
        weatherDescription = '';
      });
    }
  }

  void _showFeatureDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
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
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () => getWeather(cityController.text),
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => getWeather(''),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Skycast Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.warning),
              title: Text('Weather Alerts'),
              onTap: () => _showFeatureDialog('Weather Alerts', 'No current weather alerts.'),
            ),
            ListTile(
              leading: Icon(Icons.event),
              title: Text('Forecast Events'),
              onTap: () => _showFeatureDialog('Forecast Events', 'No special events in the forecast.'),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text('Favorites'),
              onTap: () => _showFeatureDialog('Favorites', 'Feature coming soon!'),
            ),
            ListTile(
              leading: Icon(Icons.map),
              title: Text('Radar Maps'),
              onTap: () => _showFeatureDialog('Radar Maps', 'Radar map feature is coming soon.'),
            ),
            ListTile(
              leading: Icon(Icons.library_books),
              title: Text('Weather News'),
              onTap: () => _showFeatureDialog('Weather News', 'No news available at this time.'),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () => _showFeatureDialog('Settings', 'Temperature Unit: °C / °F\nNotifications: On/Off'),
            ),
            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text('Contact Us'),
              onTap: () => _showFeatureDialog('Contact Us', 'Phone: 1234567890\nEmail: skycast@hotmail.com'),
            ),
            ListTile(
              leading: Icon(Icons.feedback),
              title: Text('Feedback'),
              onTap: () => _showFeatureDialog('Feedback', 'We value your feedback. Feature coming soon!'),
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
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.blue[800]),
            ),
            SizedBox(height: 20),
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                hintText: 'Enter city name',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white.withOpacity(0.9),
                contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                textStyle: TextStyle(fontSize: 18),
              ),
              onPressed: () => getWeather(cityController.text),
              child: Text('Get Weather by City'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                textStyle: TextStyle(fontSize: 18),
              ),
              onPressed: () => getWeather(''),
              child: Text('Get Current Location Weather'),
            ),
            SizedBox(height: 20),
            if (cityName.isNotEmpty)
              Card(
                color: Colors.white.withOpacity(0.9),
                elevation: 4,
                margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Weather in $cityName',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '$temperature°C',
                        style: TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
                      ),
                      Text(weatherDescription, style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
                      SizedBox(height: 10),
                      Text(
                        '"$quote"',
                        style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.grey[700]),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Icon(Icons.opacity, color: Colors.blue),
                              Text('Humidity'),
                              Text('$humidity%'),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.air, color: Colors.blue),
                              Text('Wind'),
                              Text('$windSpeed m/s'),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.wb_sunny, color: Colors.blue),
                              Text('UV Index'),
                              Text(uvIndex),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.cloud, color: Colors.blue),
                              Text('AQI'),
                              Text(aqi),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
