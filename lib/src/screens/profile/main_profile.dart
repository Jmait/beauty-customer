import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/screens/auth/login/login_page.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/screens/profile/edit_profile.dart';
import 'package:flutter/material.dart';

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
          child: BaseViewModel<AuthViewModel>(
              onModelReady: (model) => model.profile(),
              builder: (context, model, child) {
                if (model.isBusy) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return Column(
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
                      padding: const EdgeInsets.only(
                          top: 12, bottom: 12, right: 24, left: 24),
                      decoration: BoxDecoration(
                          color: GlobalStyles.lightPrimaryColor,
                          borderRadius: BorderRadius.circular(48)),
                      child: Row(
                        children: [
                          LoggedInUserImagePlaceholder(
                            imageUrl: globalImageUrl,
                          ),
                          const SizedBox(
                            width: 24.0,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${model.firstName} ${model.lastName}',
                                style: GlobalStyles.pSize16,
                              ),
                              const SizedBox(
                                height: 4.0,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, RouteNames.editProfilePage,
                                      arguments: UserProfileDetails(
                                        firstName: model.firstName,
                                        lastName: model.lastName,
                                        email: model.email,
                                        phoneNumber: model.phone,
                                      ));
                                },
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
                        Navigator.pushNamed(
                          context,
                          RouteNames.cardsListing,
                        );
                      },
                      cardTitle: 'Payment methods',
                      svgIcons: SvgIcons.book,
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.myReviewsPage,
                          arguments: model.myId,
                        );
                      },
                      cardTitle: 'Reviews',
                      svgIcons: SvgIcons.heart,
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.settingsPage);
                      },
                      cardTitle: 'Settings',
                      svgIcons: SvgIcons.setting,
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushNamed(
                            context, RouteNames.feedbackSupportPage);
                      },
                      cardTitle: 'Feedback and Support',
                      svgIcons: SvgIcons.message,
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    ProfileMoreCard(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()),
                            (route) => false);
                      },
                      cardTitle: 'Logout',
                      svgIcons: SvgIcons.logout,
                      isLogout: true,
                    ),
                  ],
                );
              }),
        ),
      ),
    );
  }
}

class LoggedInUserImagePlaceholder extends StatelessWidget {
  const LoggedInUserImagePlaceholder({
    super.key,
    this.imageUrl,
  });
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      width: 46,
      child: Center(
        child: imageUrl != null
            ? ProfileImage(
                imageUrl: globalImageUrl,
              )
            : Text(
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
    );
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
    return InkWell(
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
