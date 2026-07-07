import 'package:equatable/equatable.dart';
import '../../../domain/entities/breathing_method.dart';

enum MethodDetailStatus { initial, loading, success, failure }

class MethodDetailState extends Equatable {
  const MethodDetailState({
    this.status = MethodDetailStatus.initial,
    this.method,
    this.errorMessage,
  });

  final MethodDetailStatus status;
  final BreathingMethod? method;
  final String? errorMessage;

  MethodDetailState copyWith({
    MethodDetailStatus? status,
    BreathingMethod? method,
    String? errorMessage,
  }) {
    return MethodDetailState(
      status: status ?? this.status,
      method: method ?? this.method,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, method, errorMessage];
}
