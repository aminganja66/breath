import '../../domain/entities/breath_phase.dart';

/// JSON-serializable counterpart of [BreathPhase].
class BreathPhaseModel extends BreathPhase {
  const BreathPhaseModel({
    required super.kind,
    required super.label,
    required super.seconds,
  });

  factory BreathPhaseModel.fromJson(Map<String, dynamic> json) {
    return BreathPhaseModel(
      kind: BreathPhaseKind.values.byName(json['kind'] as String),
      label: json['label'] as String,
      seconds: json['seconds'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'label': label,
    'seconds': seconds,
  };
}
