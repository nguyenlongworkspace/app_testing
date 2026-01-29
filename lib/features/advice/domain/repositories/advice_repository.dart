import '../entities/advice_entity.dart';

abstract class AdviceRepository {
  Future<AdviceEntity> getAdvice();
}
