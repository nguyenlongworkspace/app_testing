import '../../domain/repositories/gps_repository.dart';
import '../datasources/gps_local_datasource.dart';

class GPSRepositoryImpl implements GPSRepository {
  final GPSLocalDataSource localDataSource;

  GPSRepositoryImpl(this.localDataSource);

  @override
  Future<Map<String, double>> getLocation() async {
    return await localDataSource.getLocation();
  }

  @override
  Future<bool> getGpsStatus() async {
    return await localDataSource.getGpsStatus();
  }
}
