sealed class OhmsLawEvent {
  const OhmsLawEvent();
}

class VoltageChanged extends OhmsLawEvent {
  const VoltageChanged(this.value);

  final String value;
}

class CurrentChanged extends OhmsLawEvent {
  const CurrentChanged(this.value);

  final String value;
}

class ResistanceChanged extends OhmsLawEvent {
  const ResistanceChanged(this.value);

  final String value;
}

class OhmsLawCalculatePressed extends OhmsLawEvent {
  const OhmsLawCalculatePressed();
}

class OhmsLawResetPressed extends OhmsLawEvent {
  const OhmsLawResetPressed();
}
