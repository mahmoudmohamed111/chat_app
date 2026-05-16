import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  String? HintText;
  Function(String)? onchange;
  bool? ObscureText;
  CustomTextFormField({
    super.key,
    this.HintText,
    this.onchange,
    this.ObscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: ObscureText!,

      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      onChanged: onchange,
      decoration: InputDecoration(
        hintText: HintText,
        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white, width: 1), // border color
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white, width: 1), // border color
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
