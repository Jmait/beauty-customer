import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? email;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Forgot password',
                      style: GlobalStyles.h25.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 88,
                  ),
                  Center(child: SvgPicture.asset(SvgIcons.padLockBig)),
                  const SizedBox(
                    height: 32,
                  ),
                  SizedBox(
                    width: 350,
                    height: 48,
                    child: Text(
                      'Enter the email linked to this account to receive a reset link',
                      style: GlobalStyles.pSize14,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 64,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                      email = v;
                    },
                    hintText: 'Email address',
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (email == null) {
                      } else {
                        ApiResponse response =
                            await model.getResetPasswordCode(email);
                        if (response.isSuccess == true && context.mounted) {
                          Navigator.pushNamed(
                            context,
                            RouteNames.codeVerification,
                            arguments: CodeRequestVerification(
                              codeToken: model.resetCodeToken,
                              email: email,
                            ),
                          );
                        } else {
                          ToastUtil.showToast(
                            context,
                            response.message.toString(),
                          );
                        }
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Send',
                  )
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
