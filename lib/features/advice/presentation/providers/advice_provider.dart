import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/models/advice.dart';
import '../../data/repositories/advice_repository.dart';

class AdviceState {
  final List<Advice> advices;
  final bool isFetching;
  final int currentStep;
  final String? error;

  AdviceState({
    required this.advices,
    required this.isFetching,
    required this.currentStep,
    this.error,
  });

  factory AdviceState.initial() {
    return AdviceState(
      advices: [Advice(id: 0, advice: "Empty")],
      isFetching: false,
      currentStep: 0,
    );
  }

  AdviceState copyWith({
    List<Advice>? advices,
    bool? isFetching,
    int? currentStep,
    String? error,
  }) {
    return AdviceState(
      advices: advices ?? this.advices,
      isFetching: isFetching ?? this.isFetching,
      currentStep: currentStep ?? this.currentStep,
      error: error ?? this.error,
    );
  }
}

class AdviceNotifier extends Notifier<AdviceState> {
  @override
  AdviceState build() => AdviceState.initial();

  AdviceRepository get _repository => ref.read(adviceRepositoryProvider);

  Future<void> startFetching() async {
    if (state.isFetching) return;

    state = state.copyWith(isFetching: true, currentStep: 0, error: null);

    for (int i = 0; i < AppConstants.adviceFetchCount; i++) {
      try {
        final advice = await _repository.getRandomAdvice();
        state = state.copyWith(
          advices: [...state.advices, advice],
          currentStep: i + 1,
        );
      } catch (e) {
        state = state.copyWith(error: e.toString());
      }

      if (i < AppConstants.adviceFetchCount - 1) {
        await Future.delayed(AppConstants.adviceFetchDelay);
      }
    }

    state = state.copyWith(isFetching: false);
  }
}

final adviceProvider = NotifierProvider<AdviceNotifier, AdviceState>(
  AdviceNotifier.new,
);
