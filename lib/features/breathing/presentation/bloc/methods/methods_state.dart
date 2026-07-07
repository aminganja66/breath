import 'package:equatable/equatable.dart';
import '../../../domain/entities/breathing_method.dart';

enum MethodsStatus { initial, loading, success, failure }

class MethodsState extends Equatable {
  const MethodsState({
    this.status = MethodsStatus.initial,
    this.methods = const [],
    this.errorMessage,
  });

  final MethodsStatus status;
  final List<BreathingMethod> methods;
  final String? errorMessage;

  MethodsState copyWith({
    MethodsStatus? status,
    List<BreathingMethod>? methods,
    String? errorMessage,
  }) {
    return MethodsState(
      status: status ?? this.status,
      methods: methods ?? this.methods,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, methods, errorMessage];
}
