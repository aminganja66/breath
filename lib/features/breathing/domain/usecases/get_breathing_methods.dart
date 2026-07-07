import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/breathing_method.dart';
import '../repositories/breathing_method_repository.dart';

/// Fetches every breathing method available to populate the home grid.
class GetBreathingMethods implements UseCase<List<BreathingMethod>, NoParams> {
  const GetBreathingMethods(this._repository);

  final BreathingMethodRepository _repository;

  @override
  Future<Either<Failure, List<BreathingMethod>>> call(NoParams params) {
    return _repository.getMethods();
  }
}
