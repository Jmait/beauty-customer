import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthDecisionPage extends StatelessWidget {
  const AuthDecisionPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(
            left: 16.0,
            right: 16.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                SvgIcons.beautyConnectLogo,
              ),
              const SizedBox(
                height: 26.0,
              ),
              Text(
                'BEAUTY CONNECT',
                style: GlobalStyles.pSize18.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 109.45,
              ),
              PrimaryButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.loginPage,
                  );
                },
                label: 'Proceed to Login',
              ),
              const SizedBox(
                height: 16,
              ),
              SecondaryButton(
                label: 'Create an account',
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.signuPage,
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
