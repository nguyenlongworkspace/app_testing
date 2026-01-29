import 'package:flutter/material.dart';

class AppConstants {
  // API URLs
  static const String adviceApiUrl = 'https://api.adviceslip.com/advice';

  // MethodChannel
  static const String gpsChannelName = 'com.example.gps_testing_app/gps';

  // Durations
  static const int adviceFetchCount = 5;
  static const Duration adviceFetchDelay = Duration(seconds: 3);
  static const Duration gpsUpdateInterval = Duration(seconds: 2);

  // Colors
  static const Color primaryGreen = Color(0xFF00C569);
  static const Color primaryBlue = Color(0xFF2E7DFF);
  static const Color primaryOrange = Color(0xFFFFA500);
  static const Color primaryRed = Color(0xFFFF5252);
  static const Color shadowColor = Colors.black12;
  static const Color borderColor = Color(0x1A9E9E9E);
}
