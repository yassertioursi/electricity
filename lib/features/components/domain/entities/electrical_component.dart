enum ComponentIcon {
  battery,
  resistor,
  led,
  motor,
  switcher,
}

class ElectricalComponent {
  const ElectricalComponent({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final ComponentIcon icon;
}
