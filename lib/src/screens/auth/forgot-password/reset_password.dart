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

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({
    super.key,
    this.payload,
  });
  final CodeRequestVerification? payload;

  @override
  Widget build(BuildContext context) {
    print('resetCode is ${payload?.code}');
    String? password;
    String? cPassword;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: SingleChildScrollView(
            child:
                BaseViewModel<AuthViewModel>(builder: (context, model, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Reset password',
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
                      'Enter the new password you want to set',
                      textAlign: TextAlign.center,
                      style: GlobalStyles.pSize16,
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  PrimaryFormField(
                    isObscure: true,
                    onChanged: (v) {
                      password = v;
                    },
                    hintText: 'Enter password',
                  ),
                  const SizedBox(
                    height: 19,
                  ),
                  PrimaryFormField(
                    isObscure: true,
                    onChanged: (v) {
                      cPassword = v;
                    },
                    hintText: 'Re-enter password',
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (password != cPassword) {
                        ToastUtil.showToast(
                          context,
                          'Password does not match',
                        );
                        return;
                      }
                      ApiResponse response = await model.resetPassword(
                        payload?.code,
                        payload?.codeToken,
                        password,
                      );
                      if (response.isSuccess == true) {
                        Navigator.popAndPushNamed(
                          context,
                          RouteNames.loginPage,
                        );
                      } else {
                        ToastUtil.showToast(
                          context,
                          response.message.toString(),
                        );
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Submit',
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
