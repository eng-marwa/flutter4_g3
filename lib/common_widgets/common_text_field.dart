import 'package:flutter/material.dart';
import 'package:flutter4_g3/utils/app_validator.dart';

class CommonTextField extends StatefulWidget {
  const CommonTextField({
    super.key,
    this.hint,
    required this.icon,
    this.controller,
    this.validator,
    required this.field,
    this.keyboardType = TextInputType.text,
  });

  final String? hint;
  final IconData icon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String field;
  final TextInputType? keyboardType;

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: widget.keyboardType,
      controller: widget.controller,
      validator:
          widget.validator ??
          (value) => AppValidator.validateNonEmpty(value, widget.field),
      decoration: InputDecoration(
        labelText: widget.hint,
        prefixIcon: Icon(widget.icon),
        filled: true,
        fillColor: Colors.grey[100], border: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.blue),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
      ),
    );
  }
}
