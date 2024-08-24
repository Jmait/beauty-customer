import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppointmentDetails extends StatelessWidget {
  const AppointmentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16),
              child: SvgPicture.asset(
                SvgIcons.calendar,
              ),
            ),
          ],
          title: Text(
            '8: 00 AM, Sat 30',
            style: GlobalStyles.pSize16,
          ),
        ),
        body: BaseViewModel<ActivitiesVm>(builder: (context, model, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  alignment: AlignmentDirectional.bottomCenter,
                  children: [
                    //Should be replaced with google maps
                    Image.asset('assets/images/demo_map.png'),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 342.91,
                        height: 52.91,
                        padding: const EdgeInsets.only(
                          left: 24.0,
                          right: 10,
                          top: 10,
                          bottom: 24,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Center(
                          child: Row(
                            children: [
                              Text(
                                'Desire spa and massage',
                                textAlign: TextAlign.center,
                                style: GlobalStyles.pSize16.copyWith(),
                              ),
                              const SizedBox(
                                width: 82,
                              ),
                              InkWell(
                                onTap: () {
                                  model.getBusinessDirection(0, 0);
                                },
                                child: SvgPicture.asset(
                                  SvgIcons.routeSquare,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, right: 16.0, bottom: 178),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Full body Wax',
                        style: GlobalStyles.pSize16.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Expanded(child: SizedBox()),
                      Column(
                        children: [
                          Text(
                            'N38,000',
                            style: GlobalStyles.pSize16.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(
                            height: 8.0,
                          ),
                          Text(
                            '55 mins',
                            style: GlobalStyles.pSize14,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                // PrimaryButton(onPressed: () {}, label: 'Book again'),
                // if ('a' != 'a')
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                  child: Column(
                    children: [
                      SecondaryButton(
                        label: 'Reschedule',
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: 16.0,
                      ),
                      SecondaryButton(
                        label: 'Cancel',
                        borderColor: const Color(0xFFA10909),
                        textColor: const Color(0xFFA10909),
                        onPressed: () {},
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
