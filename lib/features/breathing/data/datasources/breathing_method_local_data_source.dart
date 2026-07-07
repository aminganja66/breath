import '../models/breathing_method_model.dart';
import 'methods/anapanasati_data.dart';
import 'methods/box_breathing_data.dart';
import 'methods/coherent_breathing_data.dart';
import 'methods/four_seven_eight_data.dart';
import 'methods/nadi_shodhana_data.dart';
import 'methods/wim_hof_data.dart';

/// Exception thrown when a method id has no matching local definition.
class MethodNotFoundException implements Exception {
  const MethodNotFoundException(this.id);

  final String id;
}

/// Reads breathing method definitions bundled locally with the app.
/// There is no remote or persisted source — all data lives in
/// `data/datasources/methods/*_data.dart`.
abstract class BreathingMethodLocalDataSource {
  List<BreathingMethodModel> getMethods();

  BreathingMethodModel getMethodById(String id);
}

class BreathingMethodLocalDataSourceImpl
    implements BreathingMethodLocalDataSource {
  static final List<BreathingMethodModel> _allMethods = [
    boxBreathingData,
    fourSevenEightData,
    wimHofData,
    anapanasatiData,
    nadiShodhanaData,
    coherentBreathingData,
  ];

  @override
  List<BreathingMethodModel> getMethods() => List.unmodifiable(_allMethods);

  @override
  BreathingMethodModel getMethodById(String id) {
    for (final method in _allMethods) {
      if (method.id == id) return method;
    }
    throw MethodNotFoundException(id);
  }
}
