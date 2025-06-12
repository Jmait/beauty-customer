import 'package:beauty_connect_customer/constants/styles.dart';

import 'package:flutter/material.dart';

///A short form used to collect code
class CodeVerificationForm extends StatelessWidget {
  const CodeVerificationForm({
    super.key,
    this.onChanged,
    this.focusNode,
    this.controller,
  });
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 87,
      child: TextFormField(
        onChanged: onChanged,
        focusNode: focusNode,
        controller: controller,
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
  const PrimaryFormField(
      {super.key,
      required this.onChanged,
      this.isObscure = false,
      this.hintText,
      this.suffixIcon,
      this.keyboardType,
      this.prefixIcon,
      this.keyboardAction,
      this.readOnly = false,
      this.controller,
      this.onSubmitted});
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String? hintText;
  final bool isObscure;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? keyboardAction;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: 396,
      child: TextFormField(
        onChanged: onChanged,
        obscureText: isObscure,
        readOnly: readOnly,
        onFieldSubmitted: onSubmitted,
        textInputAction: keyboardAction,
        keyboardType: keyboardType,
        controller: controller,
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
