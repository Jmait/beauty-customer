import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/booking_page_vm.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ServiceBookingPage extends StatefulWidget {
  const ServiceBookingPage({super.key});

  @override
  State<ServiceBookingPage> createState() => _ServiceBookingPageState();
}

class _ServiceBookingPageState extends State<ServiceBookingPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
          body:
              BaseViewModel<BookingViewModel>(builder: (context, model, child) {
            return Stack(alignment: Alignment.bottomCenter, children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100.0),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Book an Appointment',
                        style: GlobalStyles.h25.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(
                        height: 31,
                      ),
                      Text(
                        DateFormat.yMMMM().format(model.focusedDay),
                        style: GlobalStyles.pSize16,
                      ),
                      const SizedBox(
                        height: 32,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: TableCalendar(
                              firstDay: model.firstDay,
                              lastDay: model.lastDay,
                              focusedDay: model.focusedDay,
                              calendarFormat: CalendarFormat.month,
                              headerVisible: false,
                              selectedDayPredicate: (day) {
                                return isSameDay(model.selectedDate, day);
                              },
                              onDaySelected: (selectedDay, focusedDay) {
                                model.setSelectedDay = selectedDay;
                                model.setFocusedDay = focusedDay;
                              },
                              onPageChanged: (focusedDay) {
                                model.setFocusedDay = focusedDay;
                              },
                              calendarStyle: CalendarStyle(
                                selectedDecoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF0B0C0C),
                                ),
                                selectedTextStyle:
                                    GlobalStyles.pSize16.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              daysOfWeekStyle: DaysOfWeekStyle(
                                weekdayStyle: GlobalStyles.pSize14.copyWith(
                                  color: const Color(0xFF6B6C7E),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              model.focusedDay.month + 1;
                            },
                            child: const Icon(
                              Icons.chevron_right_outlined,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 32,
                      ),
                      Text(
                        'Select an available slot',
                        style: GlobalStyles.pSize14.copyWith(
                          color: const Color(0xFF555555),
                        ),
                      ),
                      const SizedBox(
                        height: 16.0,
                      ),
                      SizedBox(
                        height: 41,
                        child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (_, i) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: GestureDetector(
                                  onTap: () {
                                    model.setSlotIndex = i;
                                  },
                                  child: Container(
                                    height: 41,
                                    width: 80,
                                    padding: const EdgeInsets.only(
                                      left: 24.0,
                                      bottom: 10.0,
                                      top: 10.0,
                                      right: 24.0,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 0,
                                        color: const Color(0xFF0B0C0C),
                                      ),
                                      borderRadius: BorderRadius.circular(40.0),
                                      color: model.selectedSlotIndex == i
                                          ? const Color(0xFF031624)
                                          : Colors.white,
                                    ),
                                    child: Text(
                                      '8:30',
                                      style: GlobalStyles.pSize16.copyWith(
                                        color: model.selectedSlotIndex == i
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                      ),
                      const SizedBox(
                        height: 48,
                      ),
                      const ServicesBookedCard(),
                      const SizedBox(
                        height: 24,
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Row(
                          children: [
                            const Icon(
                              Icons.add,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 8.0,
                            ),
                            Text(
                              'Add another service',
                              style: GlobalStyles.pSize16,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Stack(
                        alignment: AlignmentDirectional.bottomStart,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20.0),
                            child: Text(
                              'N38,000',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            '55 mins',
                            style: GlobalStyles.pSize14.copyWith(
                              color: const Color(0xFF555555),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: 156,
                        child: PrimaryButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.serviceCheckoutPage,
                            );
                          },
                          label: 'Book now',
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ]);
          })),
    );
  }
}

class ServicesBookedCard extends StatelessWidget {
  const ServicesBookedCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 98,
      width: 396,
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        color: GlobalStyles.lightPrimaryColor,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Fullbody Wax',
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Expanded(child: SizedBox()),
              Column(
                children: [
                  Text(
                    'N38,000',
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    '8:30 am - 9:25am',
                    style: GlobalStyles.pSize16
                        .copyWith(color: GlobalStyles.lightGreyColor),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
