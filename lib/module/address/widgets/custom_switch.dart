import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final String label;
  final Color activeColor;
  final ValueChanged<bool> onChanged;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
    this.activeColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      activeColor: activeColor,
      title: Text(label),
      onChanged: onChanged,
    );
  }
}
