import '../../domain/entities/advice_entity.dart';

class AdviceModel extends AdviceEntity {
  AdviceModel({required super.id, required super.advice});

  factory AdviceModel.fromJson(Map<String, dynamic> json) {
    final slip = json['slip'];
    return AdviceModel(id: slip['id'] as int, advice: slip['advice'] as String);
  }
}
