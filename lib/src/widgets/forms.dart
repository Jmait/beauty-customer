import 'package:beauty_connect_customer/constants/styles.dart';

import 'package:flutter/material.dart';

///A short form used to collect code
class CodeVerificationForm extends StatelessWidget {
  const CodeVerificationForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 87,
      child: TextFormField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          fillColor: GlobalStyles.primaryLightGreyColor,
        ),
      ),
    );
  }
}

class PrimaryFormField extends StatelessWidget {
  const PrimaryFormField({
    super.key,
    required this.onChanged,
    this.isObscure = false,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
  });
  final Function(String)? onChanged;
  final String? hintText;
  final bool isObscure;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: 396,
      child: TextFormField(
        onChanged: onChanged,
        obscureText: isObscure,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          hintStyle: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w500,
          ),
          hintText: hintText,
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(40),
            ),
            borderSide: BorderSide(
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
