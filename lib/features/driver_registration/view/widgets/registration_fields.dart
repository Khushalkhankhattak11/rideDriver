import 'package:flutter/material.dart';

import '../../../../shared/link_riders_ui.dart';
import 'registration_style.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.hint,
    this.keyboardType,
    this.prefixIcon,
    super.key,
  });

  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelCaps(label),
        const SizedBox(height: 4),
        TextField(
          keyboardType: keyboardType,
          textCapitalization: prefixIcon == null
              ? TextCapitalization.none
              : TextCapitalization.characters,
          decoration: inputDecoration(hint, prefixIcon: prefixIcon),
        ),
      ],
    );
  }
}

class PhoneField extends StatelessWidget {
  const PhoneField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LabelCaps('Phone Number'),
        const SizedBox(height: 4),
        TextField(
          keyboardType: TextInputType.phone,
          decoration: inputDecoration('300 1234567', prefix: '+92'),
        ),
      ],
    );
  }
}

class AppDropdownField extends StatelessWidget {
  const AppDropdownField({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    super.key,
  });

  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelCaps(label),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          initialValue: value,
          hint: Text(hint),
          items: items
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: onChanged,
          decoration: inputDecoration(''),
        ),
      ],
    );
  }
}
