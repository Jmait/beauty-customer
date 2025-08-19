import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/screens/activity/appointment_details.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';

import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BaseViewModel<ActivitiesVm>(builder: (context, aVm, child) {
          return Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCustomHeader(),
                const SizedBox(
                  height: 32,
                ),
                Container(
                  height: 55,
                  width: 396,
                  // padding: EdgeInsets.only(left: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: const Color(0xFFE6E7E6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(children: [
                      AppointmentStatusSwipe(
                        statusText: 'Upcoming',
                        onTap: () {
                          _controller.animateToPage(
                            0,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                          aVm.setCurrentPage(0);
                        },
                        isCurrent: aVm.currentPage == 0 ? true : false,
                      ),
                      AppointmentStatusSwipe(
                        statusText: 'Finished',
                        onTap: () {
                          aVm.setCurrentPage(1);
                          _controller.animateToPage(
                            1,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        isCurrent: aVm.currentPage == 1 ? true : false,
                      ),
                      AppointmentStatusSwipe(
                        onTap: () {
                          aVm.setCurrentPage(2);
                          _controller.animateToPage(
                            2,
                            duration: const Duration(
                              milliseconds: 300,
                            ),
                            curve: Curves.easeInOut,
                          );
                        },
                        statusText: 'Canceled',
                        isCurrent: aVm.currentPage == 2 ? true : false,
                      ),
                    ]),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Expanded(
                  child: PageView(
                    controller: _controller,
                    padEnds: false,
                    onPageChanged: (v) {
                      print(aVm.currentPage);
                      aVm.setCurrentPage(v);
                    },
                    children: [
                      userAppointments('PENDING'),
                      userAppointments('FINISHED'),
                      userAppointments('CANCELED'),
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

class AppCustomHeader extends StatelessWidget {
  const AppCustomHeader({
    super.key,
    this.title,
    this.image,
  });
  final String? title;
  final String? image;
  @override
  Widget build(BuildContext context) {
    print('image2 $globalImageUrl');
   bool _isValidImageUrl(String? url) {
  if (url == null) return false;
  final trimmed = url.trim();
  return trimmed.isNotEmpty && trimmed != "null";
}
    return Row(
      children: [
        Text(
          title ?? 'Appointments',
          style: GlobalStyles.h16.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
        const Expanded(
          child: SizedBox(),
        ),
        GestureDetector(
  onTap: () {
    Navigator.pushNamed(context, RouteNames.myProfile);
  },
  child: _isValidImageUrl(globalImageUrl)||_isValidImageUrl(image)
      ? Align(
          alignment: AlignmentDirectional.topEnd,
          child: ProfileImage(
            imageUrl: globalImageUrl ?? image ?? "",
          ),
        )
      : const LoggedInUserImagePlaceholder(),


),

      ],
    );
  }
}


class AppointmentStatusSwipe extends StatelessWidget {
  const AppointmentStatusSwipe(
      {super.key,
      required this.statusText,
      required this.isCurrent,
      this.onTap});
  final String statusText;
  final bool isCurrent;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 50,
          width: 119,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: isCurrent
                  ? const Color(0xFF031624)
                  : const Color(0xFFE6E7E6)),
          child: Center(
            child: Text(
              statusText,
              style: GlobalStyles.pSize16.copyWith(
                color: isCurrent ? Colors.white : const Color(0xFF4A4A4A),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  const AppointmentCard(
      {super.key,
      this.businessName,
      required this.status,
      this.month,
      this.onTap,
      this.day,
      this.time,
      this.serviceName});
  final Function()? onTap;
  final String status;
  final String? time;
  final String? serviceName;
  final String? businessName;
  final String? month;
  final String? day;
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
                  color: status == 'PENDING'
                      ? const Color(0xFFE0FCDB)
                      : status == 'FINISHED'
                          ? const Color(0xFF3F403F)
                          : const Color(0xFF840B0B),
                  child: Text(
                    status,
                    style: GlobalStyles.pSize12.copyWith(
                      fontWeight: FontWeight.w500,
                      color: status == 'PENDING'
                          ? const Color(0xFF247117)
                          : status == 'FINISHED'
                              ? const Color(0xFFE7E7E7)
                              : const Color(0xFFFFCECE),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  '$serviceName',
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
                    '$businessName',
                    style: GlobalStyles.pSize16,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              ],
            ),
            const Expanded(child: SizedBox()),
            Column(
              children: [
                Flexible(
                  child: Text(
                    '$month',
                    style: GlobalStyles.pSize16,
                  ),
                ),
                Flexible(
                  child: Text(
                    '$day',
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 24,
                    ),
                  ),
                ),
                const SizedBox(height: 4.0),
                Flexible(
                    child: Text(
                  '$time',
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
            height: 150,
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

Widget userAppointments(String status) {
  return BaseViewModel<ActivitiesVm>(onModelReady: (model) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      model.userActivities(status);
    });
  }, builder: (context, model, child) {
    if (model.isBusy) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    if (model.activitiesList!.isEmpty) {
      return const SingleChildScrollView(
        child: AppointmentEmptyStateCard(),
      );
    }
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: ListView.builder(
          itemCount: model.activitiesList!.length,
          itemBuilder: (_, i) {
            final activity = model.activitiesList?[i];
            String dateString = '${activity?.startTime}';
            DateTime dateTime = DateTime.parse(dateString);
            // print()
            String dayName = DateFormat('dd').format(dateTime);
            String month = DateFormat('MMMM').format(dateTime);
            String time = DateFormat('h:mm a').format(dateTime);
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: AppointmentCard(
                time: time,
                month: month,
                serviceName: activity?.service!.name,
                day: dayName,
                businessName: activity?.business?.name,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RouteNames.appointmentDetails,
                    arguments: BookedAppointMentDetails(
                      bookingId: activity?.id,
                      date: activity?.startTime,
                      businessName: activity?.business!.name,
                      address: activity?.business!.address1,
                      status: activity?.status,
                      serviceName: activity?.service?.name,
                      price: activity?.service?.price.toString(),
                      businessImage: activity?.business!.imagePath![0],
                      lat: double.parse(
                          '${activity?.business!.location1?.coordinates![0] ?? 0}'),
                      lng: double.parse(
                          '${activity?.business!.location1?.coordinates![1] ?? 0}'),
                    ),
                  );
                },
                status: '${activity?.status}',
              ),
            );
          }),
    );
  });
}
