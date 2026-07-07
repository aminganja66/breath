import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_breathing_method_by_id.dart';
import 'method_detail_event.dart';
import 'method_detail_state.dart';

/// Loads a single breathing method for the detail page.
class MethodDetailBloc extends Bloc<MethodDetailEvent, MethodDetailState> {
  MethodDetailBloc({required GetBreathingMethodById getBreathingMethodById})
    : _getBreathingMethodById = getBreathingMethodById,
      super(const MethodDetailState()) {
    on<MethodDetailRequested>(_onRequested);
  }

  final GetBreathingMethodById _getBreathingMethodById;

  Future<void> _onRequested(
    MethodDetailRequested event,
    Emitter<MethodDetailState> emit,
  ) async {
    emit(state.copyWith(status: MethodDetailStatus.loading));
    final result = await _getBreathingMethodById(
      GetBreathingMethodByIdParams(event.id),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: MethodDetailStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (method) => emit(
        state.copyWith(status: MethodDetailStatus.success, method: method),
      ),
    );
  }
}
