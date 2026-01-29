import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/advice_model.dart';

abstract class AdviceRemoteDataSource {
  Future<AdviceModel> getRandomAdvice();
}

class AdviceRemoteDataSourceImpl implements AdviceRemoteDataSource {
  final Dio dio;

  AdviceRemoteDataSourceImpl(this.dio);

  @override
  Future<AdviceModel> getRandomAdvice() async {
    final response = await dio.get(AppConstants.adviceApiUrl);

    if (response.statusCode == 200) {
      final data = response.data;
      if (data is String) {
        return AdviceModel.fromJson(json.decode(data));
      }
      return AdviceModel.fromJson(data as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load advice');
    }
  }
}
