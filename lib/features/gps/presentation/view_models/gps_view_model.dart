import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/usecases/gps_usecases.dart';

class GPSViewModel extends ChangeNotifier {
  final GetLocationUseCase getLocationUseCase;
  final GetGpsStatusUseCase getGpsStatusUseCase;

  bool _isRunning = false;
  bool _isGpsEnabled = false;
  bool _isSearching = false;
  double _latitude = 0.0;
  double _longitude = 0.0;
  Timer? _timer;

  bool get isRunning => _isRunning;
  bool get isGpsEnabled => _isGpsEnabled;
  bool get isSearching => _isSearching;
  double get latitude => _latitude;
  double get longitude => _longitude;

  GPSViewModel({
    required this.getLocationUseCase,
    required this.getGpsStatusUseCase,
  }) {
    _checkGpsStatus();
  }

  void toggleTracking() {
    _isRunning = !_isRunning;
    if (_isRunning) {
      _startTracking();
    } else {
      _stopTracking();
      _isSearching = false;
    }
    notifyListeners();
  }

  void _startTracking() {
    _timer?.cancel();
    _timer = Timer.periodic(AppConstants.gpsUpdateInterval, (timer) {
      _updateAll();
    });
    _updateAll(); // Initial update
  }

  void _stopTracking() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _updateAll() async {
    await _checkGpsStatus();
    await _fetchLocation();
  }

  Future<void> _checkGpsStatus() async {
    try {
      final bool status = await getGpsStatusUseCase();
      _isGpsEnabled = status;
      notifyListeners();
    } on PlatformException catch (e) {
      debugPrint("Failed to get GPS status: '${e.message}'.");
    }
  }

  Future<void> _fetchLocation() async {
    if (!_isGpsEnabled || !_isRunning) return;
    try {
      _isSearching = true;
      notifyListeners();

      final Map<String, double> pos = await getLocationUseCase();
      _latitude = pos['latitude'] ?? 0.0;
      _longitude = pos['longitude'] ?? 0.0;
      _isSearching = false;
      notifyListeners();
    } on PlatformException catch (e) {
      debugPrint("Failed to get location: '${e.message}'.");
      if (e.code == 'UNAVAILABLE') {
        _isSearching = true;
      } else {
        _isSearching = false;
      }
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _stopTracking();
    super.dispose();
  }
}
