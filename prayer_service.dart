import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class PrayerService {
  static final FlutterLocalNotificationsPlugin _notifications = 
      FlutterLocalNotificationsPlugin();

  static Future<void> initNotifications() async {
    tz.initializeTimeZones();
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    final InitializationSettings initializationSettings =
        const InitializationSettings(android: initializationSettingsAndroid);
    await _notifications.initialize(initializationSettings);
  }

  static Future<Map<String, String>> getPrayerTimes() async {
    try {
      Position position = await Geolocator.getCurrentPosition();
      final response = await http.get(Uri.parse(
        'http://api.aladhan.com/v1/timings/${position.latitude},${position.longitude}?method=5'
      ));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data']['timings'];
        return {
          'Fajr': data['Fajr'],
          'Dhuhr': data['Dhuhr'],
          'Asr': data['Asr'],
          'Maghrib': data['Maghrib'],
          'Isha': data['Isha'],
        };
      }
    } catch (e) {}
    return {};
  }
}