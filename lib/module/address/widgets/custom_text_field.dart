import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextInputType keyboardType;
  final String? initialValue;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String?>? onSaved;
  final int maxLines;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.initialValue,
    this.validator,
    this.onSaved,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) Text(label!),
        if (label != null) const SizedBox(height: 5),
        TextFormField(
          initialValue: initialValue,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.black),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
          validator: validator,
          onSaved: onSaved,
        ),
      ],
    );
  }
}
