import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
import 'package:flutter/material.dart';

class SignupPageStepOne extends StatelessWidget {
  const SignupPageStepOne({super.key});

  @override
  Widget build(BuildContext context) {
    String? firstName;
    String? lastName;
    String? password;
    String? rePassword;
    String? email;
    String? phoneNumber;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: BaseViewModel<AuthViewModel>(builder: (context, model, child) {
            return Padding(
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
                              Navigator.pushNamed(
                                  context, RouteNames.loginPage);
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
                    hintText: 'First name',
                    onChanged: (v) {
                      firstName = v;
                    },
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    hintText: 'Last name',
                    onChanged: (v) {
                      lastName = v;
                    },
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    hintText: '07033XXXX',
                    onChanged: (v) {
                      phoneNumber = v;
                    },
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {
                      email = v;
                    },
                    hintText: 'Email Address',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    isObscure: model.isVisibleOne,
                    onChanged: (v) {
                      password = v;
                    },
                    suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleOne
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityOne(!model.isVisibleOne);
                      },
                    ),
                    hintText: 'Create password',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    isObscure: model.isVisibleTwo,
                    onChanged: (v) {
                      rePassword = v;
                    },
                    suffixIcon: IconButton(
                      icon: Icon(
                        model.isVisibleTwo
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        model.setVisibilityOne(!model.isVisibleTwo);
                      },
                    ),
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
                      onPressed: () async {
                        if (rePassword != password) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              content: Text(
                                'Password does\'t match',
                                style: GlobalStyles.pSize12,
                              ),
                            ),
                          );
                          return;
                        }
                        if (email != null &&
                            password != null &&
                            phoneNumber != null &&
                            firstName != null &&
                            lastName != null) {
                          SignupRequestBody body = SignupRequestBody(
                            deviceId: 'xxcet',
                            email: email,
                            phoneNumber: phoneNumber,
                            password: password,
                            lastName: lastName,
                            firstName: firstName,
                            type: 'USER',
                          );
                          final ApiResponse res = await model.signup(body);
                          if (res.statusCode == 0 && context.mounted) {
                            Navigator.pushNamed(
                              context,
                              RouteNames.homePage,
                            );
                          } else {
                            if (context.mounted) {
                              ToastUtil.showToast(context, '${res.message}');
                            }
                          }
                        } else {
                          ToastUtil.showToast(
                            context,
                            'Please fill all missing fields',
                          );
                        }
                      },
                      label: model.isBusy ? 'Please wait...' : 'Continue',
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
