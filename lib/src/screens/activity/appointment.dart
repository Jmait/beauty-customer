import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class AppointmentPage extends StatelessWidget {
  const AppointmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.myProfile);
                },
                child: Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: SvgPicture.asset(
                    SvgIcons.profileCircle,
                  ),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              Text(
                'Activity',
                style: GlobalStyles.h25.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(
                height: 80,
              ),
              //  const   Expanded(
              //       child: SingleChildScrollView(
              //           child: const AppointmentEmptyStateCard()),
              //     ),
              Expanded(
                child: ListView.builder(itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: AppointmentCard(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.appointmentDetails,
                        );
                      },
                      status: 'Confirmed',
                    ),
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  const AppointmentCard({super.key, required this.status, this.onTap});
  final Function()? onTap;
  final String status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 118,
        width: 394,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFABABAB)),
            borderRadius: BorderRadius.circular(16.0)),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: const Color(0xFFE0FCDB),
                  child: Text(
                    status,
                    style: GlobalStyles.pSize12.copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF247117),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  'Full Body Wax',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(
                  height: 4.0,
                ),
                SizedBox(
                  height: 21,
                  width: 174,
                  child: Text(
                    'Desire Spa and masssage',
                    style: GlobalStyles.pSize16,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            ),
            const Expanded(child: SizedBox()),
            Column(
              children: [
                Text(
                  'September',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  height: 16.0,
                ),
                Text(
                  '30',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4.0),
                Flexible(
                    child: Text(
                  '8:00AM',
                  style: GlobalStyles.pSize16,
                ))
              ],
            )
          ],
        ),
      ),
    );
  }
}

class AppointmentEmptyStateCard extends StatelessWidget {
  const AppointmentEmptyStateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            SvgIcons.comingSoon,
          ),
        ),
        Text(
          'No Appointments Yet',
          style: GlobalStyles.pSize20.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          width: 350,
          height: 48,
          child: Text(
            'Your upcoming and past appointments will appear here when you book',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 70),
        PrimaryButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteNames.searchPage);
          },
          label: 'Search Services',
        )
      ],
    );
  }
}
