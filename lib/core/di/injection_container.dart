import 'package:get_it/get_it.dart';
import '../../features/breathing/data/datasources/breathing_method_local_data_source.dart';
import '../../features/breathing/data/repositories/breathing_method_repository_impl.dart';
import '../../features/breathing/domain/repositories/breathing_method_repository.dart';
import '../../features/breathing/domain/usecases/get_breathing_method_by_id.dart';
import '../../features/breathing/domain/usecases/get_breathing_methods.dart';
import '../../features/breathing/presentation/bloc/methods/methods_bloc.dart';
import '../../features/breathing/presentation/bloc/methods/method_detail_bloc.dart';
import '../../features/breathing/presentation/bloc/session/breathing_session_bloc.dart';

/// Global service locator. Call [initDependencies] once before [runApp].
final GetIt sl = GetIt.instance;

void initDependencies() {
  // Data sources
  sl.registerLazySingleton<BreathingMethodLocalDataSource>(
    () => BreathingMethodLocalDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<BreathingMethodRepository>(
    () => BreathingMethodRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetBreathingMethods(sl()));
  sl.registerLazySingleton(() => GetBreathingMethodById(sl()));

  // Blocs
  sl.registerFactory(() => MethodsBloc(getBreathingMethods: sl()));
  sl.registerFactory(() => MethodDetailBloc(getBreathingMethodById: sl()));
  sl.registerFactory(() => BreathingSessionBloc());
}
