import 'package:flutter/material.dart';

import '../../domain/entities/electrical_component.dart';
import '../widgets/component_card.dart';

class ComponentsPage extends StatelessWidget {
  const ComponentsPage({super.key});

  List<ElectricalComponent> _buildComponents() {
    return const [
      ElectricalComponent(
        title: 'Battery',
        description:
            'Stores electrical energy and supplies power to electronic circuits efficiently.',
        icon: ComponentIcon.battery,
      ),
      ElectricalComponent(
        title: 'Resistor',
        description:
            'Limits current flow and protects components from excessive electrical damage.',
        icon: ComponentIcon.resistor,
      ),
      ElectricalComponent(
        title: 'LED',
        description:
            'Emits light when current flows through semiconductor material in circuit.',
        icon: ComponentIcon.led,
      ),
      ElectricalComponent(
        title: 'Motor',
        description:
            'Converts electrical energy into mechanical motion for various devices and systems.',
        icon: ComponentIcon.motor,
      ),
      ElectricalComponent(
        title: 'Switch',
        description:
            'Controls current flow by opening or closing electrical circuit connections.',
        icon: ComponentIcon.switcher,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final components = _buildComponents();

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final contentWidth = maxWidth > 720 ? 720.0 : maxWidth;
          final isWide = contentWidth >= 560;
          final spacing = 16.0;
          final horizontalPadding = maxWidth < 400 ? 16.0 : 24.0;
          final cardWidth =
              isWide ? (contentWidth - spacing) / 2 : contentWidth;

          return Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Electrical Components',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Five essentials to understand basic circuits quickly.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF5F6F70),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: components
                          .map(
                            (component) => SizedBox(
                              width: cardWidth,
                              child: ComponentCard(component: component),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
