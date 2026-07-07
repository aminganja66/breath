import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/breathing_method.dart';
import '../../domain/repositories/breathing_method_repository.dart';
import '../datasources/breathing_method_local_data_source.dart';

class BreathingMethodRepositoryImpl implements BreathingMethodRepository {
  const BreathingMethodRepositoryImpl(this._localDataSource);

  final BreathingMethodLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<BreathingMethod>>> getMethods() async {
    try {
      return Right(_localDataSource.getMethods());
    } catch (_) {
      return const Left(LocalDataFailure('Could not load breathing methods.'));
    }
  }

  @override
  Future<Either<Failure, BreathingMethod>> getMethodById(String id) async {
    try {
      return Right(_localDataSource.getMethodById(id));
    } on MethodNotFoundException {
      return Left(NotFoundFailure('No breathing method found for id "$id".'));
    } catch (_) {
      return const Left(LocalDataFailure('Could not load breathing method.'));
    }
  }
}
