import 'package:equatable/equatable.dart';

/// Base class for all recoverable failures surfaced through
/// repository `Either<Failure, T>` results.
abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// Raised when a requested breathing method cannot be found locally.
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

/// Raised for unexpected errors reading the bundled local data source.
class LocalDataFailure extends Failure {
  const LocalDataFailure(super.message);
}
