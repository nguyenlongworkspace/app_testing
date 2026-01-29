import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/advice_entity.dart';
import '../../domain/usecases/get_advice_usecase.dart';

class AdviceViewModel extends ChangeNotifier {
  final GetAdviceUseCase getAdviceUseCase;

  final List<AdviceEntity> _advices = [AdviceEntity(id: 0, advice: "Empty")];

  bool _isFetching = false;
  int _currentStep = 0;
  final int _totalSteps = AppConstants.adviceFetchCount;

  List<AdviceEntity> get advices => _advices;
  bool get isFetching => _isFetching;
  int get currentStep => _currentStep;
  int get totalSteps => _totalSteps;

  AdviceViewModel({required this.getAdviceUseCase});

  void addAdvice(AdviceEntity advice) {
    _advices.add(advice);
    notifyListeners();
  }

  Future<void> startFetching() async {
    if (_isFetching) return;

    _isFetching = true;
    _currentStep = 0;
    notifyListeners();

    try {
      for (int i = 1; i <= _totalSteps; i++) {
        final advice = await getAdviceUseCase();
        addAdvice(advice);

        _currentStep = i;
        notifyListeners();

        if (i < _totalSteps) {
          await Future.delayed(AppConstants.adviceFetchDelay);
        }
      }
    } catch (e) {
      debugPrint('Error fetching advice: $e');
    } finally {
      _isFetching = false;
      notifyListeners();
    }
  }

  void stopFetching() {
    _isFetching = false;
    notifyListeners();
  }
}
