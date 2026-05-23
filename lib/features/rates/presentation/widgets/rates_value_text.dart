import 'package:flutter/material.dart';

class RatesValueText extends StatelessWidget {
  const RatesValueText({required this.label, required this.value, super.key});

  final String label;
  final double? value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelMedium),
        const SizedBox(height: 2),
        Text(_formatRate(value), style: textTheme.bodyLarge),
      ],
    );
  }

  String _formatRate(double? value) {
    if (value == null) {
      return '-';
    }
    return value.toStringAsFixed(value < 10 ? 4 : 2);
  }
}
