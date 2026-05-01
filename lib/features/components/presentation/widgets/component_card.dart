import 'package:flutter/material.dart';

import '../../domain/entities/electrical_component.dart';

class ComponentCard extends StatelessWidget {
  const ComponentCard({
    super.key,
    required this.component,
  });

  final ElectricalComponent component;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: theme.colorScheme.primary.withOpacity(0.12),
            child: Icon(
              _iconFor(component.icon),
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  component.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  component.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF5F6F70),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(ComponentIcon icon) {
    switch (icon) {
      case ComponentIcon.battery:
        return Icons.battery_full;
      case ComponentIcon.resistor:
        return Icons.electrical_services;
      case ComponentIcon.led:
        return Icons.lightbulb_outline;
      case ComponentIcon.motor:
        return Icons.settings;
      case ComponentIcon.switcher:
        return Icons.toggle_on_outlined;
    }
  }
}
