import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final String? Function(String?)? myValidator;
  final TextEditingController? myCustomController;
  final Icon myIcon;

  const CustomTextFormField({
    super.key,
    required this.label,
    this.myValidator,
    this.myCustomController,
    required this.myIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        label: Text(label),
        border: OutlineInputBorder(),
        prefixIcon: myIcon,
      ),
      validator: myValidator,
      controller: myCustomController,
    );
  }
}
