import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/booking_page_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ServiceBookingPage extends StatefulWidget {
  const ServiceBookingPage({super.key, this.serviceOrdered});
  final List<ServicesOrderJson>? serviceOrdered;
  @override
  State<ServiceBookingPage> createState() => _ServiceBookingPageState();
}

class _ServiceBookingPageState extends State<ServiceBookingPage> {
  late List<int> selectedIndices;
  late bool newDateSelected;
  @override
  void initState() {
    super.initState();
    selectedIndices = List<int>.filled(widget.serviceOrdered!.length, -1);
    newDateSelected = false;
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.serviceOrdered!.fold(
        0,
        (previousValue, element) =>
            previousValue + int.parse('${element.price ?? 0}'));
    final totalMins = widget.serviceOrdered!.fold(
        0,
        (previousValue, element) =>
            previousValue + int.parse('${element.duration ?? 0}'));
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
        ),
        body: BaseViewModel<BookingViewModel>(
            onModelReady: (model) =>
                model.setServiceSelected(widget.serviceOrdered),
            builder: (context, model, child) {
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
                                  if (selectedDay.isBefore(DateTime.now()
                                      .subtract(const Duration(days: 1)))) {
                                    model.setFocusedDay = focusedDay;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'You cannot select a past date.',
                                          style: GlobalStyles.pSize12,
                                        ),
                                      ),
                                    );
                                    return;
                                  } else {
                                    model.setSelectedDay = selectedDay;
                                    model.setFocusedDay = focusedDay;
                                  }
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
                          height: 26,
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
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  'Add another service',
                                  style: GlobalStyles.pSize16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Text(
                          'Select an available slot for each service',
                          style: GlobalStyles.pSize14.copyWith(
                            color: const Color(0xFF555555),
                          ),
                        ),
                        const SizedBox(
                          height: 48,
                        ),
                        Column(
                          children: List.generate(
                            model.serviceSelected!.length,
                            (serviceIndex) => Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Dismissible(
                                    key: ValueKey(
                                        '${model.serviceSelected?[serviceIndex].serviceId}'),
                                    background: Container(
                                      color: Colors.red,
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: const Icon(Icons.delete,
                                          color: Colors.white),
                                    ),
                                    direction: DismissDirection.startToEnd,
                                    confirmDismiss: (direction) async {
                                      if (direction ==
                                          DismissDirection.startToEnd) {
                                        return showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: Text(
                                              'Confirm Deletion',
                                              style: GlobalStyles.pSize16,
                                            ),
                                            content: Text(
                                              'Are you sure you want to delete this item?',
                                              style: GlobalStyles.pSize14,
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.of(context)
                                                        .pop(false),
                                                child: Text(
                                                  'Cancel',
                                                  style: GlobalStyles.pSize12,
                                                ),
                                              ),
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.of(context)
                                                        .pop(true),
                                                child: Text(
                                                  'Delete',
                                                  style: GlobalStyles.pSize12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }
                                      return false;
                                    },
                                    onDismissed: (direction) {
                                      if (direction.name ==
                                          DismissDirection.startToEnd.name) {
                                        model.removeService(model
                                            .serviceSelected?[serviceIndex]
                                            .serviceId);

                                        if (model.serviceSelected!.isEmpty) {
                                          model.cancelBookingList();
                                          Navigator.pop(context);
                                        }
                                      }
                                    },
                                    child: Column(
                                      children: [
                                        ServicesBookedCard(
                                          serviceName: widget
                                              .serviceOrdered?[serviceIndex]
                                              .serviceName,
                                          serviceId: widget
                                              .serviceOrdered?[serviceIndex]
                                              .serviceId,
                                          price: widget
                                              .serviceOrdered?[serviceIndex]
                                              .price,
                                        ),
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 16.0),
                                          child: SizedBox(
                                            height: 41,
                                            child: BaseViewModel<ServiceApiVm>(
                                                onModelReady: (m) {
                                              WidgetsBinding.instance
                                                  .addPostFrameCallback(
                                                      (timeStamp) {
                                                m.getSelectedServiceTimeSlot(
                                                  '${model.dateWithTime(model.selectedDate)}',
                                                  widget
                                                      .serviceOrdered?[
                                                          serviceIndex]
                                                      .serviceId,
                                                );
                                              });
                                            }, builder: (context, m, child) {
                                              if (model.newDate == true) {
                                                WidgetsBinding.instance
                                                    .addPostFrameCallback(
                                                        (timeStamp) {
                                                  model.newDatePicked(false);
                                                });
                                                if (m.isBusy == false) {
                                                  WidgetsBinding.instance
                                                      .addPostFrameCallback(
                                                          (timeStamp) {
                                                    m.getSelectedServiceTimeSlot(
                                                      '${model.dateWithTime(model.selectedDate)}',
                                                      widget
                                                          .serviceOrdered?[
                                                              serviceIndex]
                                                          .serviceId,
                                                    );
                                                  });
                                                }
                                              }
                                              if (m.isBusy) {
                                                return Text(
                                                  'Looking for time available...',
                                                  style: GlobalStyles.pSize12,
                                                );
                                              }
                                              if (m.availableTime!.isEmpty) {
                                                return Text(
                                                  'No time available for booking',
                                                  style: GlobalStyles.pSize14,
                                                );
                                              }
                                              return ListView.builder(
                                                  itemCount:
                                                      m.availableTime!.length,
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemBuilder:
                                                      (_, timeCardIndex) {
                                                    return AppointmentTimeCard(
                                                      time: m.availableTime![
                                                              timeCardIndex]
                                                          .split('T')[1]
                                                          .substring(0, 5),
                                                      cardIndex:
                                                          selectedIndices[
                                                              serviceIndex],
                                                      timeIndex: timeCardIndex,
                                                      onTap: () {
                                                        BookingRequestBody b =
                                                            BookingRequestBody(
                                                                serviceId: model
                                                                    .serviceSelected?[
                                                                        serviceIndex]
                                                                    .serviceId,
                                                                date: m.availableTime?[
                                                                    timeCardIndex]);
                                                        model
                                                            .addOrUpdateBookingRequest(
                                                                b);
                                                        setState(() {
                                                          selectedIndices[
                                                                  serviceIndex] =
                                                              timeCardIndex;
                                                        });
                                                      },
                                                    );
                                                  });
                                            }),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                                'N$total',
                                style: GlobalStyles.pSize16.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              '$totalMins mins',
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
                              if (model.bookingRequestBody.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Only services with time slot can be booked',
                                      style: GlobalStyles.pSize12,
                                    ),
                                  ),
                                );
                                return;
                              }
                              Navigator.pushNamed(
                                context,
                                RouteNames.serviceCheckoutPage,
                                arguments: {
                                  'serviceOrdered': widget.serviceOrdered,
                                  'bookingBody': model.bookingRequestBody,
                                  'providerId': model.providerId,
                                  'providerName': model.providerName
                                },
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
            }),
      ),
    );
  }
}
