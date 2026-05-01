import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/calculate_ohms_law.dart';
import 'ohms_law_event.dart';
import 'ohms_law_state.dart';

class OhmsLawBloc extends Bloc<OhmsLawEvent, OhmsLawState> {
  OhmsLawBloc({CalculateOhmsLaw? calculate})
      : _calculate = calculate ?? CalculateOhmsLaw(),
        super(OhmsLawState.initial()) {
    on<VoltageChanged>(_onVoltageChanged);
    on<CurrentChanged>(_onCurrentChanged);
    on<ResistanceChanged>(_onResistanceChanged);
    on<OhmsLawCalculatePressed>(_onCalculatePressed);
    on<OhmsLawResetPressed>(_onResetPressed);
  }

  final CalculateOhmsLaw _calculate;

  void _onVoltageChanged(VoltageChanged event, Emitter<OhmsLawState> emit) {
    emit(
      state.copyWith(
        voltageText: event.value,
        status: OhmsStatus.idle,
        result: null,
        errorMessage: null,
      ),
    );
  }

  void _onCurrentChanged(CurrentChanged event, Emitter<OhmsLawState> emit) {
    emit(
      state.copyWith(
        currentText: event.value,
        status: OhmsStatus.idle,
        result: null,
        errorMessage: null,
      ),
    );
  }

  void _onResistanceChanged(
    ResistanceChanged event,
    Emitter<OhmsLawState> emit,
  ) {
    emit(
      state.copyWith(
        resistanceText: event.value,
        status: OhmsStatus.idle,
        result: null,
        errorMessage: null,
      ),
    );
  }

  void _onCalculatePressed(
    OhmsLawCalculatePressed event,
    Emitter<OhmsLawState> emit,
  ) {
    final invalidMessage = _invalidInputMessage();
    if (invalidMessage != null) {
      emit(
        state.copyWith(
          status: OhmsStatus.error,
          result: null,
          errorMessage: invalidMessage,
        ),
      );
      return;
    }

    final voltage = _parse(state.voltageText);
    final current = _parse(state.currentText);
    final resistance = _parse(state.resistanceText);

    try {
      final result = _calculate(
        voltage: voltage,
        current: current,
        resistance: resistance,
      );
      emit(
        state.copyWith(
          status: OhmsStatus.success,
          result: result,
          errorMessage: null,
        ),
      );
    } on ArgumentError catch (error) {
      emit(
        state.copyWith(
          status: OhmsStatus.error,
          result: null,
          errorMessage: error.message as String?,
        ),
      );
    }
  }

  void _onResetPressed(
    OhmsLawResetPressed event,
    Emitter<OhmsLawState> emit,
  ) {
    emit(OhmsLawState.initial());
  }

  String? _invalidInputMessage() {
    final rawInputs = [
      state.voltageText,
      state.currentText,
      state.resistanceText,
    ];

    for (final value in rawInputs) {
      if (value.trim().isNotEmpty && double.tryParse(value.trim()) == null) {
        return 'Enter valid numbers for the inputs.';
      }
    }

    final providedCount = rawInputs
        .map((value) => value.trim())
        .where((value) => value.isNotEmpty)
        .length;

    if (providedCount != 2) {
      return 'Enter exactly two values to calculate the third.';
    }

    return null;
  }

  double? _parse(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return double.tryParse(trimmed);
  }
}
