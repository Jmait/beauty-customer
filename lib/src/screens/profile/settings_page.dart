import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/screens/auth/login/login_page.dart';
import 'package:beauty_connect_customer/src/screens/payments/cards.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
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
                      Navigator.pushNamed(
                        context,
                        RouteNames.changePassword,
                      );
                    },
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Change Password',
                    svgIcons: SvgIcons.passwordCheck,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  ProfileMoreCard(
                    onTap: () {},
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Privacy Policy',
                    svgIcons: SvgIcons.export,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  ProfileMoreCard(
                    onTap: () {},
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Terms of use',
                    svgIcons: SvgIcons.export,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  ProfileMoreCard(
                    onTap: () {},
                    fontWeight: FontWeight.w400,
                    cardTitle: 'Terms and conditions',
                    svgIcons: SvgIcons.export,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  BaseViewModel<AuthViewModel>(
                      builder: (context, model, child) {
                    return ProfileMoreCard(
                      onTap: () async {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return Dialog(
                                child: CustomAlertDialog(
                                  content:
                                      'Are you sure you want to delete your account. This action cannot be undone',
                                  acceptText: 'Delete account',
                                  onAccept: () async {
                                    ApiResponse response =
                                        await model.deleteProfile();
                                    if (response.isSuccess == true &&
                                        context.mounted) {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const LoginPage()),
                                        (route) => false,
                                      );
                                    } else {
                                      ToastUtil.showToast(
                                        context,
                                        response.message.toString(),
                                      );
                                    }
                                  },
                                ),
                              );
                            });
                      },
                      fontWeight: FontWeight.w400,
                      cardTitle: 'Delete Account',
                      svgIcons: SvgIcons.trash,
                      isLogout: true,
                    );
                  }),
                ],
              ),
            )));
  }
}
