import 'dart:async';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/constants/app_constants.dart';

class GPSState {
  final double latitude;
  final double longitude;
  final bool isRunning;
  final bool isGpsEnabled;

  GPSState({
    required this.latitude,
    required this.longitude,
    required this.isRunning,
    required this.isGpsEnabled,
  });

  factory GPSState.initial() {
    return GPSState(
      latitude: 16.1667, // Default Hue/Danang area
      longitude: 107.8333,
      isRunning: false,
      isGpsEnabled: false,
    );
  }

  GPSState copyWith({
    double? latitude,
    double? longitude,
    bool? isRunning,
    bool? isGpsEnabled,
  }) {
    return GPSState(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isRunning: isRunning ?? this.isRunning,
      isGpsEnabled: isGpsEnabled ?? this.isGpsEnabled,
    );
  }
}

class GPSNotifier extends Notifier<GPSState> {
  static const _channel = MethodChannel(AppConstants.gpsChannelName);
  Timer? _timer;

  @override
  GPSState build() {
    _checkGpsStatus();
    ref.onDispose(() => _timer?.cancel());
    return GPSState.initial();
  }

  Future<void> _checkGpsStatus() async {
    try {
      final bool enabled = await _channel.invokeMethod('getGpsStatus');
      state = state.copyWith(isGpsEnabled: enabled);
    } catch (_) {
      state = state.copyWith(isGpsEnabled: false);
    }
  }

  void toggleTracking() {
    if (state.isRunning) {
      _stopTracking();
    } else {
      _startTracking();
    }
  }

  void _startTracking() {
    state = state.copyWith(isRunning: true);
    _checkGpsStatus();
    _timer = Timer.periodic(AppConstants.gpsUpdateInterval, (timer) async {
      await _checkGpsStatus();
      if (state.isGpsEnabled) {
        await _fetchLocation();
      }
    });
  }

  void _stopTracking() {
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(isRunning: false);
  }

  Future<void> _fetchLocation() async {
    try {
      final Map<dynamic, dynamic>? result = await _channel.invokeMethod(
        'getLocation',
      );
      if (result != null) {
        state = state.copyWith(
          latitude: result['latitude'] as double,
          longitude: result['longitude'] as double,
        );
      }
    } catch (e) {
      // Error fetching location
    }
  }
}

final gpsProvider = NotifierProvider<GPSNotifier, GPSState>(GPSNotifier.new);
