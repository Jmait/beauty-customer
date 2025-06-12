import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PersonalDetailsPage extends StatelessWidget {
  const PersonalDetailsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 16,
                  ),
                  child: SizedBox(
                    height: 35,
                    width: 244,
                    child: Text(
                      'Review and Confirm',
                      style: GlobalStyles.h1.copyWith(
                        fontSize: 25.92,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 24,
                ),
                Stack(
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      child: Center(
                        child: Text(
                          'DO',
                          style: GlobalStyles.pSize20.copyWith(
                            fontSize: 36,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      decoration: BoxDecoration(
                        gradient: GlobalStyles.primaryLinearGradientColor,
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 57, left: 62),
                      child: SvgPicture.asset(
                        'assets/icons/image-pick.svg',
                        height: 32,
                        width: 32,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 48,
                ),
                PrimaryFormWithLabel(
                  label: 'First Name',
                  hintText: 'Danny',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 12,
                ),
                PrimaryFormWithLabel(
                  label: 'Last Name',
                  hintText: 'Danny',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 12,
                ),
                PrimaryFormWithLabel(
                  label: 'Email Address',
                  hintText: 'dannyyoung@gmail.com',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 12,
                ),
                PrimaryFormWithLabel(
                  label: 'Phone Number',
                  hintText: '+234',
                  onChanged: (v) {},
                ),
                const SizedBox(
                  height: 30,
                ),
                const Divider(),
                const SizedBox(
                  height: 8,
                ),
                PrimaryButton(onPressed: () {}, label: 'Continue')
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PrimaryFormWithLabel extends StatelessWidget {
  const PrimaryFormWithLabel({
    super.key,
    required this.label,
    required this.onChanged,
    this.readOnly = false,
    this.hintText,
    this.controller,
  });
  final String label;
  final Function(String)? onChanged;
  final String? hintText;
  final bool readOnly;
  final TextEditingController? controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        PrimaryFormField(
          onChanged: onChanged,
          readOnly: readOnly,
          hintText: hintText,
          controller: controller,
        ),
      ],
    );
  }
}
