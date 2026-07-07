import 'package:equatable/equatable.dart';

abstract class MethodDetailEvent extends Equatable {
  const MethodDetailEvent();

  @override
  List<Object?> get props => [];
}

/// Requests the full definition of a single method by [id].
class MethodDetailRequested extends MethodDetailEvent {
  const MethodDetailRequested(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
