import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/screens.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ServiceBookingCheckOutPage extends StatelessWidget {
  const ServiceBookingCheckOutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                child: Text(
                  'Checkout',
                  style: GlobalStyles.h25.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(
                height: 31,
              ),
              const Padding(
                padding: EdgeInsets.only(left: 16.0, right: 16.0),
                child: Column(
                  children: [
                    ServicesBookedCard(),
                    SizedBox(
                      height: 8.0,
                    ),
                    ServicesBookedCard(),
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              const Divider(
                thickness: 2.0,
              ),
              const SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(
                    bottom: 48.0, left: 16.0, right: 16.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Sub total (2 services)',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'N38,000',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Row(
                      children: [
                        Text(
                          'Booking Fee',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'N3000',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Divider(),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Text(
                          'Total',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'N40,000',
                          style: GlobalStyles.pSize16
                              .copyWith(fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 2.0,
              ),
              const SizedBox(
                height: 40,
              ),
              Center(
                child: Container(
                  height: 101,
                  width: 391,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBFBFB),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  padding: const EdgeInsets.only(
                      left: 24, right: 24, top: 16, bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(SvgIcons.dangerAlert),
                      const SizedBox(
                        width: 18.0,
                      ),
                      SizedBox(
                        width: 301,
                        child: Text(
                          'Cancel  for free up to 48 hours ahead, otherwise you will be charged 50% of the service price for late cancellation',
                          style: GlobalStyles.pSize16.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 48.0,
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 40),
                child: PrimaryButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RouteNames.serviceBookingSuccessPage,
                    );
                  },
                  label: 'Checkout',
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
