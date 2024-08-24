import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPageOne extends StatelessWidget {
  const OnboardingPageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.white,
      body: BaseViewModel<AuthViewModel>(onModelReady: (model) async {
        bool isLoggedIn = await model.startupDecision();
        if (isLoggedIn && context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouteNames.homePage,
            (Route<dynamic> route) => false, // Removes all previous routes
          );
        }
      }, builder: (context, model, child) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 204.0, right: 61, left: 60),
              child: Center(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 253,
                          width: 253,
                          child: Card(
                            elevation: 15.65,
                            shadowColor: Colors.grey,
                            surfaceTintColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(31.3),
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 19.0, right: 18),
                              child: Column(
                                children: [
                                  const SizedBox(
                                    height: 12.0,
                                  ),
                                  SizedBox(
                                    height: 12,
                                    width: 108,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      color: const Color(0xFbD9D9D9),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 38.0,
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 216,
                                    child: Card(
                                      color: const Color(0xFbD9D9D9),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(0),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15.0,
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 216,
                                    child: Card(
                                      color: const Color(0xFbD9D9D9),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(0),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 15.0,
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 216,
                                    child: Card(
                                      color: const Color(0xFbD9D9D9),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(0),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 54,
                        ),
                        Column(
                          children: [
                            SizedBox(
                              width: 272,
                              height: 58,
                              child: Text(
                                'Find the best stores for all services you need',
                                textAlign: TextAlign.center,
                                style: GlobalStyles.pSize20.copyWith(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            SizedBox(
                              width: 295,
                              height: 42,
                              child: Text(
                                'Easy appointment managemnt tools and celndar with notifications',
                                textAlign: TextAlign.center,
                                style: GlobalStyles.pSize16.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    SizedBox(
                      width: 307,
                      height: 272,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 32.0),
                            child: Align(
                              alignment: AlignmentDirectional.topStart,
                              child: Container(
                                height: 56,
                                width: 56,
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: SvgPicture.asset(
                                    'assets/icons/note.svg',
                                    height: 10,
                                    width: 10,
                                  ),
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.red,
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                  color: GlobalStyles.lightPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: 109.57,
                              top: 74,
                            ),
                            child: Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: SizedBox(
                                height: 70,
                                width: 70,
                                child: Container(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: SvgPicture.asset(
                                      'assets/icons/calendar-add.svg',
                                      height: 10,
                                      width: 10,
                                    ),
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.red,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(50),
                                    ),
                                    color: GlobalStyles.lightPrimaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 127.22, right: 18.43),
                            child: Align(
                              alignment: AlignmentDirectional.bottomCenter,
                              child: SizedBox(
                                height: 82,
                                width: 82,
                                child: Container(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: SvgPicture.asset(
                                      'assets/icons/volume-high.svg',
                                      height: 10,
                                      width: 10,
                                    ),
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.red,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(50),
                                    ),
                                    color: GlobalStyles.lightPrimaryColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 60,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0),
              child: PrimaryButton(
                label: 'Next',
                onPressed: () {
                  Navigator.pushNamed(context, RouteNames.onboardingPage2);
                },
              ),
            ),
          ],
        );
      }),
    ));
  }
}
