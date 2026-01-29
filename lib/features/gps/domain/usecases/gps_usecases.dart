import '../repositories/gps_repository.dart';

class GetLocationUseCase {
  final GPSRepository repository;

  GetLocationUseCase(this.repository);

  Future<Map<String, double>> call() async {
    return await repository.getLocation();
  }
}

class GetGpsStatusUseCase {
  final GPSRepository repository;

  GetGpsStatusUseCase(this.repository);

  Future<bool> call() async {
    return await repository.getGpsStatus();
  }
}
