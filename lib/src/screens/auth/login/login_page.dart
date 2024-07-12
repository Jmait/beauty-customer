import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? _email;
    String? _password;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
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
                        'Log in',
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
                            'Don’t have an account? ',
                            style: GlobalStyles.pSize16,
                          ),
                          const SizedBox(
                            width: 8.0,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RouteNames.signuPage);
                            },
                            child: Text(
                              'Sign up',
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
                    onChanged: (v) {
                      _email = v;
                    },
                    hintText: 'Email Address',
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  PrimaryFormField(
                    isObscure: true,
                    onChanged: (v) {
                      _password = v;
                    },
                    hintText: 'Password',
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RouteNames.forgotPassword,
                      );
                    },
                    child: Text(
                      'Forgot password?',
                      style: GlobalStyles.pSize14
                          .copyWith(color: const Color(0xFF4A4A4A)),
                    ),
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
                        ApiResponse m = await model.login(
                          LoginRequestBody(
                            email: _email,
                            password: _password,
                          ),
                        );
                        if (m.statusCode == 0 && context.mounted) {
                          Navigator.pushNamed(
                            context,
                            RouteNames.homePage,
                          );
                        } else {
                          print(m.message);
                        }
                      },
                      label: 'Continue',
                    ),
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  Text(
                    'No account Yet?',
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Sign up as customer',
                      style: GlobalStyles.pSize16.copyWith(
                        color: GlobalStyles.primaryColorOne,
                      ),
                    ),
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
