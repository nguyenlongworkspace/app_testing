import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../domain/models/advice.dart';

class AdviceRepository {
  final Dio _dio;

  AdviceRepository(this._dio);

  Future<Advice> getRandomAdvice() async {
    try {
      final response = await _dio.get('https://api.adviceslip.com/advice');
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is String) {
          return Advice.fromJson(jsonDecode(data) as Map<String, dynamic>);
        }
        return Advice.fromJson(data as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load advice');
      }
    } catch (e) {
      throw Exception('Error fetching advice: $e');
    }
  }
}

final adviceRepositoryProvider = Provider<AdviceRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AdviceRepository(dio);
});
