# Skycast Weather App

Skycast is a clean, modern mobile weather application built using **Flutter**. It allows users to search for real-time weather information by entering a city name or by dynamically utilizing the device's GPS to look up the weather at their current location.

---

## Features

* **Dual-Location Lookup:** Get live weather forecasts by typing a specific city name or by fetching your immediate coordinates using device GPS.
* **Comprehensive Metrics:** Displays vital environmental data including temperature, conditions, humidity, and wind speed.
* **Advanced Placeholders:** Ready-built infrastructure slots for structural extensions like UV Index updates, Air Quality Index (AQI) tracking, and custom weather alerts.
* **Navigation Drawer Interface:** Quick access to settings, user feedback dialogs, saved favorites, and contact protocols without cluttering the main screen.
* **Sleek UI/UX:** Styled with a vibrant, intuitive blue linear gradient background designed to fit seamlessly on any mobile display form factor.

---

## Architecture & Core Packages

The application relies on the following standard Flutter dependencies to function:

| Package | Purpose |
| --- | --- |
| `http` | Handles asynchronous REST API network communication requests to external services. |
| `geolocator` | Intersects native system location services to query real-time device coordinate maps. |
| `dart:convert` | Decodes incoming raw JSON payload objects cleanly into accessible Dart structures. |

---

## Installation & Setup

### Prerequisites

* Ensure you have the **Flutter SDK** installed and configured on your computer.
* A registered account on [OpenWeatherMap](https://openweathermap.org/) to obtain a free API access key.

### Steps to Run

1. **Clone the repository:**
```bash
git clone https://github.com/your-username/skycast-weather-flutter.git
cd skycast-weather-flutter

```


2. **Install dependencies:**
Fetch the necessary packages by running:
```bash
flutter pub get

```


3. **Configure your API Key:**
Open `lib/main.dart`, locate line 38 inside the `getWeather` method, and swap out the placeholder value with your live OpenWeather token:
```dart
// Locate this line:
String apiKey = 'YOUR_API_KEY_HERE'; 

// Replace it with:
String apiKey = 'your_actual_32_character_api_key_goes_here';

```


4. **Launch the Application:**
Ensure you have an emulator active or a physical debug device connected, then run:
```bash
flutter run

```



---

## Platform-Specific Permissions

Because this app utilizes device GPS tracking, you must add the following configuration permissions to your project files before compiling for production:

### 🤖 Android (`android/app/src/main/AndroidManifest.xml`)

Add these entries inside the `<manifest>` tag:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />

```

### 🍏 iOS (`ios/Runner/Info.plist`)

Add these string description keys inside the main `<dict>` block:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Skycast requires access to your location to fetch localized real-time weather information updates.</string>

```

---
