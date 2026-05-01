import '../entities/ohms_result.dart';

class CalculateOhmsLaw {
  OhmsResult call({
    double? voltage,
    double? current,
    double? resistance,
  }) {
    final providedCount =
        [voltage, current, resistance].where((value) => value != null).length;

    if (providedCount != 2) {
      throw ArgumentError(
        'Enter exactly two values to calculate the third.',
      );
    }

    if (voltage == null) {
      return OhmsResult(
        field: OhmsField.voltage,
        value: current! * resistance!,
      );
    }

    if (current == null) {
      if (resistance == 0) {
        throw ArgumentError('Resistance must be greater than zero.');
      }
      return OhmsResult(
        field: OhmsField.current,
        value: voltage / resistance!,
      );
    }

    if (resistance == null) {
      if (current == 0) {
        throw ArgumentError('Current must be greater than zero.');
      }
      return OhmsResult(
        field: OhmsField.resistance,
        value: voltage / current,
      );
    }

    throw ArgumentError('Enter exactly two values to calculate the third.');
  }
}
