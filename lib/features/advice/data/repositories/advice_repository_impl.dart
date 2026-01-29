import '../../domain/entities/advice_entity.dart';
import '../../domain/repositories/advice_repository.dart';
import '../datasources/advice_remote_datasource.dart';

class AdviceRepositoryImpl implements AdviceRepository {
  final AdviceRemoteDataSource remoteDataSource;

  AdviceRepositoryImpl(this.remoteDataSource);

  @override
  Future<AdviceEntity> getAdvice() async {
    return await remoteDataSource.getRandomAdvice();
  }
}
