import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/breathing_method.dart';
import '../repositories/breathing_method_repository.dart';

class GetBreathingMethodByIdParams extends Equatable {
  const GetBreathingMethodByIdParams(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

/// Fetches a single breathing method to populate the detail/session pages.
class GetBreathingMethodById
    implements UseCase<BreathingMethod, GetBreathingMethodByIdParams> {
  const GetBreathingMethodById(this._repository);

  final BreathingMethodRepository _repository;

  @override
  Future<Either<Failure, BreathingMethod>> call(
    GetBreathingMethodByIdParams params,
  ) {
    return _repository.getMethodById(params.id);
  }
}
