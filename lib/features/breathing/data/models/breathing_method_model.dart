import '../../domain/entities/breathing_animation_type.dart';
import '../../domain/entities/breathing_method.dart';
import 'breath_phase_model.dart';

/// JSON-serializable counterpart of [BreathingMethod].
class BreathingMethodModel extends BreathingMethod {
  const BreathingMethodModel({
    required super.id,
    required super.name,
    required super.tradition,
    required super.description,
    required super.phases,
    required super.cyclesPerRound,
    required super.defaultRounds,
    required super.animationType,
    super.roundClosingPhases = const [],
  });

  factory BreathingMethodModel.fromJson(Map<String, dynamic> json) {
    return BreathingMethodModel(
      id: json['id'] as String,
      name: json['name'] as String,
      tradition: json['tradition'] as String,
      description: json['description'] as String,
      phases: (json['phases'] as List<dynamic>)
          .map((p) => BreathPhaseModel.fromJson(p as Map<String, dynamic>))
          .toList(),
      roundClosingPhases: (json['roundClosingPhases'] as List<dynamic>? ?? [])
          .map((p) => BreathPhaseModel.fromJson(p as Map<String, dynamic>))
          .toList(),
      cyclesPerRound: json['cyclesPerRound'] as int,
      defaultRounds: json['defaultRounds'] as int,
      animationType: BreathingAnimationType.values.byName(
        json['animationType'] as String,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tradition': tradition,
    'description': description,
    'phases': phases
        .map((p) => (p as BreathPhaseModel).toJson())
        .toList(),
    'roundClosingPhases': roundClosingPhases
        .map((p) => (p as BreathPhaseModel).toJson())
        .toList(),
    'cyclesPerRound': cyclesPerRound,
    'defaultRounds': defaultRounds,
    'animationType': animationType.name,
  };
}
