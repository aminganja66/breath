import 'package:dartz/dartz.dart';
import '../error/failure.dart';

/// Contract every domain use case implements: takes [Params] and returns
/// either a [Failure] or the successful result [R], asynchronously.
abstract class UseCase<R, Params> {
  Future<Either<Failure, R>> call(Params params);
}

/// Marker used by use cases that take no parameters.
class NoParams {
  const NoParams();
}
