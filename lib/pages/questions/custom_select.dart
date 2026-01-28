// lib/widgets/custom_select.dart
import 'package:flutter/material.dart';

class CustomSelect extends StatelessWidget {
  final List<PrivacyOption> options;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String hint;

  CustomSelect({
    required this.options,
    required this.value,
    required this.onChanged,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      hint: Text(hint),
      items: options
          .map(
            (option) => DropdownMenuItem<String>(
              value: option.value,
              child: Row(
                children: [
                  Icon(option.icon, size: 18),
                  const SizedBox(width: 8),
                  Text(option.text),
                ],
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

class PrivacyOption {
  final IconData icon;
  final String text;
  final String value;

  PrivacyOption({required this.icon, required this.text, required this.value});
}
