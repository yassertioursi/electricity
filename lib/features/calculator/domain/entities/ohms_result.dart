enum OhmsField {
  voltage,
  current,
  resistance,
}

class OhmsResult {
  const OhmsResult({
    required this.field,
    required this.value,
  });

  final OhmsField field;
  final double value;

  String get label {
    switch (field) {
      case OhmsField.voltage:
        return 'Voltage';
      case OhmsField.current:
        return 'Current';
      case OhmsField.resistance:
        return 'Resistance';
    }
  }

  String get unit {
    switch (field) {
      case OhmsField.voltage:
        return 'V';
      case OhmsField.current:
        return 'A';
      case OhmsField.resistance:
        return 'Ohm';
    }
  }
}
