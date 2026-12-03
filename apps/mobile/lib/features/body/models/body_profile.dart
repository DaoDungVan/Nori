/// Mirrors the body schemas in packages/shared.
enum Sex { female, male }

enum ActivityLevel {
  mostlySitting('mostly_sitting'),
  onFeet('on_feet'),
  physicalWork('physical_work');

  const ActivityLevel(this.wire);

  final String wire;
}

/// What the user enters.
class BodyInput {
  const BodyInput({
    required this.heightCm,
    required this.weightKg,
    required this.birthYear,
    required this.sex,
    required this.activity,
  });

  factory BodyInput.fromJson(Map<String, Object?> json) => BodyInput(
    heightCm: json['heightCm']! as int,
    weightKg: (json['weightKg']! as num).toDouble(),
    birthYear: json['birthYear']! as int,
    sex: Sex.values.byName(json['sex']! as String),
    activity: ActivityLevel.values.firstWhere(
      (level) => level.wire == json['activityLevel'],
    ),
  );

  final int heightCm;
  final double weightKg;
  final int birthYear;
  final Sex sex;
  final ActivityLevel activity;

  Map<String, Object?> toJson() => {
    'heightCm': heightCm,
    'weightKg': weightKg,
    'birthYear': birthYear,
    'sex': sex.name,
    'activityLevel': activity.wire,
  };
}

/// Why a number is not offered.
enum EnergyLimit { underAge, underweight }

/// Where the weight sits for the height.
enum WeightBand { under, within, above }

/// Worked out by the server. A null number must not be offered.
class EnergyEstimate {
  const EnergyEstimate({
    this.restingKcal,
    this.dailyBurnKcal,
    this.loseTargetKcal,
    this.maintainTargetKcal,
    this.limit,
    this.bmi,
    this.band,
    this.referenceKg,
  });

  factory EnergyEstimate.fromJson(Map<String, Object?> json) => EnergyEstimate(
    restingKcal: json['restingKcal'] as int?,
    dailyBurnKcal: json['dailyBurnKcal'] as int?,
    loseTargetKcal: json['loseTargetKcal'] as int?,
    maintainTargetKcal: json['maintainTargetKcal'] as int?,
    limit: switch (json['limit']) {
      'under_age' => EnergyLimit.underAge,
      'underweight' => EnergyLimit.underweight,
      _ => null,
    },
    bmi: (json['bmi'] as num?)?.toDouble(),
    band: WeightBand.values.asNameMap()[json['weightBand']],
    referenceKg: switch (json['referenceWeightKg']) {
      {'min': final int min, 'max': final int max} => (min: min, max: max),
      _ => null,
    },
  );

  final int? restingKcal;
  final int? dailyBurnKcal;
  final int? loseTargetKcal;
  final int? maintainTargetKcal;
  final EnergyLimit? limit;
  final double? bmi;
  final WeightBand? band;
  final ({int min, int max})? referenceKg;
}

class BodyProfile {
  const BodyProfile({required this.input, required this.estimate});

  factory BodyProfile.fromJson(Map<String, Object?> json) => BodyProfile(
    input: BodyInput.fromJson(json),
    estimate: EnergyEstimate.fromJson(
      json['estimate']! as Map<String, Object?>,
    ),
  );

  final BodyInput input;
  final EnergyEstimate estimate;
}
