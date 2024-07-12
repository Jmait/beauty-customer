import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:flutter/material.dart';

class SignupPageStepOne extends StatelessWidget {
  const SignupPageStepOne({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sign Up',
                      textAlign: TextAlign.center,
                      style: GlobalStyles.h25.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(
                      height: 16.0,
                    ),
                    Row(
                      children: [
                        Text(
                          'Already have an account?',
                          style: GlobalStyles.pSize16,
                        ),
                        const SizedBox(
                          width: 8.0,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, RouteNames.loginPage);
                          },
                          child: Text(
                            'Log in',
                            style: GlobalStyles.pSize16.copyWith(
                              color: GlobalStyles.primaryColorOne,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 32,
                ),
                PrimaryFormField(
                  onChanged: (v) {},
                  hintText: 'Email Address',
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormField(
                  onChanged: (v) {},
                  hintText: 'Create password',
                ),
                const SizedBox(
                  height: 24,
                ),
                PrimaryFormField(
                  onChanged: (v) {},
                  hintText: 'Re-enter password',
                ),
                const SizedBox(
                  height: 56,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 12.0,
                    bottom: 12,
                  ),
                  child: PrimaryButton(
                      onPressed: () {
                        Navigator.pushNamed(
                            context, RouteNames.personalDetailsPage);
                      },
                      label: 'Continue'),
                ),
                const SizedBox(
                  height: 80,
                ),
                Text(
                  'Are you a customer?',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteNames.loginPage);
                  },
                  child: Text(
                    'Log in as customer',
                    style: GlobalStyles.pSize16.copyWith(
                      color: GlobalStyles.primaryColorOne,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
