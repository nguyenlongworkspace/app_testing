import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';

abstract class GPSLocalDataSource {
  Future<Map<String, double>> getLocation();
  Future<bool> getGpsStatus();
}

class GPSLocalDataSourceImpl implements GPSLocalDataSource {
  static const _channel = MethodChannel(AppConstants.gpsChannelName);

  @override
  Future<Map<String, double>> getLocation() async {
    final pos = await _channel.invokeMethod<Map<dynamic, dynamic>>(
      'getLocation',
    );
    if (pos != null) {
      return {
        'latitude': (pos['latitude'] as num).toDouble(),
        'longitude': (pos['longitude'] as num).toDouble(),
      };
    }
    throw PlatformException(
      code: 'UNAVAILABLE',
      message: 'Native source returned null',
    );
  }

  @override
  Future<bool> getGpsStatus() async {
    final bool status = await _channel.invokeMethod('getGpsStatus');
    return status;
  }
}
