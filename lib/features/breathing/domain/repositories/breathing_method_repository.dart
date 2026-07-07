import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/breathing_method.dart';

/// Source of truth for breathing method definitions. Implemented locally
/// today (no backend), but callers depend only on this abstraction.
abstract class BreathingMethodRepository {
  Future<Either<Failure, List<BreathingMethod>>> getMethods();

  Future<Either<Failure, BreathingMethod>> getMethodById(String id);
}
