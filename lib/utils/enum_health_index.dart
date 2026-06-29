enum HealthIndex {
  HeartRate,
  OxygenSaturation,
  Temperature,
  Activity,
  BloodPressure,
  Stress,
  BloodSugarRisk,
  BloodPressureRisk,
}

extension HealthIndexExtension on HealthIndex {
  /// 현지화 키. 패키지는 번역을 수행하지 않으므로, 표시 문자열은
  /// 소비 앱이 자신의 i18n 라이브러리로 이 키를 번역해 사용한다.
  /// 예) `Text(index.labelKey.tr())`
  String get labelKey {
    switch (this) {
      case HealthIndex.HeartRate:
        return 'heart_rate';
      case HealthIndex.BloodPressure:
        return 'blood_pressure';
      case HealthIndex.OxygenSaturation:
        return 'oxygen';
      case HealthIndex.Temperature:
        return 'temperature';
      case HealthIndex.Stress:
        return 'stress';
      case HealthIndex.Activity:
        return 'activity';
      case HealthIndex.BloodPressureRisk:
        return 'blood_pressure_danger';
      case HealthIndex.BloodSugarRisk:
        return 'blood_sugar_danger';
      default:
        return '';
    }
  }

  /// 더 이상 패키지 내부에서 번역하지 않는다. [labelKey]를 사용하고
  /// 앱 레이어에서 번역하라.
  @Deprecated('Use labelKey and translate at the app layer')
  String get title => labelKey;

  String get unit {
    switch (this) {
      case HealthIndex.HeartRate:
        return 'bpm';
      case HealthIndex.BloodPressure:
        return 'mmHg';
      case HealthIndex.OxygenSaturation:
        return '%';
      case HealthIndex.Temperature:
        return '°C';
      case HealthIndex.Stress:
        return '%';
      case HealthIndex.Activity:
        return 'kcal';
      default:
        return '';
    }
  }

  String get iconPath {
    switch (this) {
      case HealthIndex.HeartRate:
        return 'assets/img/icon_heartrate.png';
      case HealthIndex.BloodPressure:
      case HealthIndex.BloodPressureRisk:
        return 'assets/img/icon_bpm.png';
      case HealthIndex.OxygenSaturation:
        return 'assets/img/icon_oxygen.png';
      case HealthIndex.Temperature:
        return 'assets/img/icon_temperature.png';
      case HealthIndex.Stress:
        return 'assets/img/icon_stress.png';
      case HealthIndex.Activity:
        return 'assets/img/icon_activity.png';
      case HealthIndex.BloodSugarRisk:
        return 'assets/img/icon_blood_sugar.png';
      default:
        return '';
    }
  }
}
