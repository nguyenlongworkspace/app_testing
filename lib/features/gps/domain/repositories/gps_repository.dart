abstract class GPSRepository {
  Future<Map<String, double>> getLocation();
  Future<bool> getGpsStatus();
}
