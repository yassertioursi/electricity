import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/widgets/rounded_button.dart';
import '../../../../shared/widgets/section_card.dart';
import '../bloc/ohms_law_bloc.dart';
import '../bloc/ohms_law_event.dart';
import '../bloc/ohms_law_state.dart';
import '../widgets/result_card.dart';

class OhmsCalculatorPage extends StatefulWidget {
  const OhmsCalculatorPage({super.key});

  @override
  State<OhmsCalculatorPage> createState() => _OhmsCalculatorPageState();
}

class _OhmsCalculatorPageState extends State<OhmsCalculatorPage> {
  final TextEditingController _voltageController = TextEditingController();
  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _resistanceController = TextEditingController();

  @override
  void dispose() {
    _voltageController.dispose();
    _currentController.dispose();
    _resistanceController.dispose();
    super.dispose();
  }

  void _resetInputs() {
    _voltageController.clear();
    _currentController.clear();
    _resistanceController.clear();
    context.read<OhmsLawBloc>().add(const OhmsLawResetPressed());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final contentWidth = maxWidth > 720 ? 720.0 : maxWidth;
          final isWide = contentWidth >= 560;
          final spacing = 16.0;
          final horizontalPadding = maxWidth < 400 ? 16.0 : 24.0;
          final fieldWidth =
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
                      "Ohm's Law Calculator",
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Enter any two values to calculate the third instantly.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF5F6F70),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              SizedBox(
                                width: fieldWidth,
                                child: _buildInputField(
                                  label: 'Voltage (V)',
                                  controller: _voltageController,
                                  onChanged: (value) => context
                                      .read<OhmsLawBloc>()
                                      .add(VoltageChanged(value)),
                                ),
                              ),
                              SizedBox(
                                width: fieldWidth,
                                child: _buildInputField(
                                  label: 'Current (I)',
                                  controller: _currentController,
                                  onChanged: (value) => context
                                      .read<OhmsLawBloc>()
                                      .add(CurrentChanged(value)),
                                ),
                              ),
                              SizedBox(
                                width: fieldWidth,
                                child: _buildInputField(
                                  label: 'Resistance (R)',
                                  controller: _resistanceController,
                                  onChanged: (value) => context
                                      .read<OhmsLawBloc>()
                                      .add(ResistanceChanged(value)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: fieldWidth,
                                child: RoundedButton(
                                  label: 'Calculate',
                                  onPressed: () => context
                                      .read<OhmsLawBloc>()
                                      .add(const OhmsLawCalculatePressed()),
                                ),
                              ),
                              SizedBox(
                                width: fieldWidth,
                                child: RoundedButton(
                                  label: 'Reset',
                                  isPrimary: false,
                                  onPressed: _resetInputs,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<OhmsLawBloc, OhmsLawState>(
                      builder: (context, state) {
                        Widget child = const SizedBox.shrink();

                        if (state.status == OhmsStatus.success &&
                            state.result != null) {
                          child = ResultCard(result: state.result!);
                        } else if (state.status == OhmsStatus.error &&
                            state.errorMessage != null) {
                          child = _ErrorCard(message: state.errorMessage!);
                        }

                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 280),
                          child: child,
                        );
                      },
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

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      ],
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Enter value',
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: theme.colorScheme.onErrorContainer,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onErrorContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
