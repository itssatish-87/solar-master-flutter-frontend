// lib/widgets/labeled_field.dart
import 'package:flutter/material.dart';

typedef FieldValidator = String? Function(String?);

class LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final FieldValidator? validator;
  final bool isDense;

  const LabeledField({
    Key? key,
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.isDense = false,
  }) : super(key: key);

  InputDecoration _decoration(BuildContext context) => InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: Colors.grey[400]),
    contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: isDense ? 8 : 14),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.9), width: 1.8),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
      borderRadius: BorderRadius.circular(8),
    ),
    filled: true,
    fillColor: Colors.white,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: Theme.of(context).primaryColor)),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: _decoration(context),
          validator: validator,
        ),
      ],
    );
  }
}
