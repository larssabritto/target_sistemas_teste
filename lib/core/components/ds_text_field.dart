import 'package:flutter/material.dart';

class DsTextField extends StatelessWidget {
  const DsTextField({
    super.key,
    required this.label,
    required this.controller,
    this.icon,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final IconData? icon;
  final ValueChanged<String>? onSubmitted;

  void _emit() {
    onSubmitted?.call(controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: icon != null
            ? IconButton(
                icon: Icon(icon),
                onPressed: _emit,
              )
            : null,
      ),
      maxLines: 3,
      textInputAction: TextInputAction.send,
      onSubmitted: (_) => _emit(),
    );
  }
}
