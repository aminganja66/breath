import 'package:equatable/equatable.dart';

abstract class MethodsEvent extends Equatable {
  const MethodsEvent();

  @override
  List<Object?> get props => [];
}

/// Requests the full list of breathing methods for the home grid.
class MethodsRequested extends MethodsEvent {
  const MethodsRequested();
}
