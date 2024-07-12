import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/auth/login/login_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
            ),
            body: Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 72),
                    child: Text(
                      'Settings',
                      style: GlobalStyles.h25.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.myReviewsPage);
                    },
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Change Password',
                    svgIcons: SvgIcons.passwordCheck,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                          (route) => false);
                    },
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Delete Account',
                    svgIcons: SvgIcons.trash,
                    isLogout: true,
                  ),
                ],
              ),
            )));
  }
}
