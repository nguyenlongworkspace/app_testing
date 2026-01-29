import '../entities/advice_entity.dart';
import '../repositories/advice_repository.dart';

class GetAdviceUseCase {
  final AdviceRepository repository;

  GetAdviceUseCase(this.repository);

  Future<AdviceEntity> call() async {
    return await repository.getAdvice();
  }
}
