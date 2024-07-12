import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/auth/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(),
            body: Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile',
                    style: GlobalStyles.h25.copyWith(
                      fontSize: 24.0,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Container(
                    height: 71,
                    width: 396,
                    padding: EdgeInsets.only(
                        top: 12, bottom: 12, right: 24, left: 24),
                    decoration: BoxDecoration(
                        color: GlobalStyles.lightPrimaryColor,
                        borderRadius: BorderRadius.circular(48)),
                    child: Row(
                      children: [
                        Container(
                          height: 46,
                          width: 46,
                          child: Center(
                            child: Text(
                              'DO',
                              style: GlobalStyles.pSize20.copyWith(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          decoration: BoxDecoration(
                            gradient: GlobalStyles.primaryLinearGradientColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        const SizedBox(
                          width: 24.0,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Danny Ombeh',
                              style: GlobalStyles.pSize16,
                            ),
                            const SizedBox(
                              height: 4.0,
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                'Edit profile',
                                style: GlobalStyles.pSize14,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 75.5,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.paymentMethods);
                    },
                    cardTitle: 'Payment methods',
                    svgIcons: SvgIcons.book,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.myReviewsPage);
                    },
                    cardTitle: 'Reviews',
                    svgIcons: SvgIcons.heart,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.settingsPage);
                    },
                    cardTitle: 'Settings',
                    svgIcons: SvgIcons.setting,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouteNames.feedbackSupportPage);
                    },
                    cardTitle: 'Feedback and Support',
                    svgIcons: SvgIcons.message,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                          (route) => false);
                    },
                    cardTitle: 'Logout',
                    svgIcons: SvgIcons.logout,
                    isLogout: true,
                  ),
                ],
              ),
            )));
  }
}

class ProfileMoreCard extends StatelessWidget {
  const ProfileMoreCard(
      {super.key,
      required this.cardTitle,
      this.isLogout = false,
      this.onTap,
      this.fontWeight,
      required this.svgIcons});
  final String cardTitle;
  final String svgIcons;
  final Function()? onTap;
  final bool isLogout;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(svgIcons),
              const SizedBox(
                width: 8.0,
              ),
              Text(
                cardTitle,
                style: GlobalStyles.pSize16.copyWith(
                    fontWeight: fontWeight ?? FontWeight.w500,
                    color:
                        isLogout ? GlobalStyles.primaryColorOne : Colors.black),
              ),
              const Expanded(child: SizedBox()),
              const SizedBox(
                height: 24,
                width: 24,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 15.5,
          ),
          Divider(),
        ],
      ),
    );
  }
}
