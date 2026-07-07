import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecase/usecase.dart';
import '../../../domain/usecases/get_breathing_methods.dart';
import 'methods_event.dart';
import 'methods_state.dart';

/// Loads the catalogue of breathing methods shown on the home grid.
class MethodsBloc extends Bloc<MethodsEvent, MethodsState> {
  MethodsBloc({required GetBreathingMethods getBreathingMethods})
    : _getBreathingMethods = getBreathingMethods,
      super(const MethodsState()) {
    on<MethodsRequested>(_onRequested);
  }

  final GetBreathingMethods _getBreathingMethods;

  Future<void> _onRequested(
    MethodsRequested event,
    Emitter<MethodsState> emit,
  ) async {
    emit(state.copyWith(status: MethodsStatus.loading));
    final result = await _getBreathingMethods(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: MethodsStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (methods) => emit(
        state.copyWith(status: MethodsStatus.success, methods: methods),
      ),
    );
  }
}
