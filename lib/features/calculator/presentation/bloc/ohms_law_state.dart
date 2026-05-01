import '../../domain/entities/ohms_result.dart';

enum OhmsStatus {
  idle,
  success,
  error,
}

class OhmsLawState {
  const OhmsLawState({
    required this.voltageText,
    required this.currentText,
    required this.resistanceText,
    required this.status,
    required this.result,
    required this.errorMessage,
  });

  final String voltageText;
  final String currentText;
  final String resistanceText;
  final OhmsStatus status;
  final OhmsResult? result;
  final String? errorMessage;

  factory OhmsLawState.initial() {
    return const OhmsLawState(
      voltageText: '',
      currentText: '',
      resistanceText: '',
      status: OhmsStatus.idle,
      result: null,
      errorMessage: null,
    );
  }

  OhmsLawState copyWith({
    String? voltageText,
    String? currentText,
    String? resistanceText,
    OhmsStatus? status,
    OhmsResult? result,
    String? errorMessage,
  }) {
    return OhmsLawState(
      voltageText: voltageText ?? this.voltageText,
      currentText: currentText ?? this.currentText,
      resistanceText: resistanceText ?? this.resistanceText,
      status: status ?? this.status,
      result: result,
      errorMessage: errorMessage,
    );
  }
}
