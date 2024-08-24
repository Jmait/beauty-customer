import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/src/screens/home/chats/chat_page.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class BookingSuccessPage extends StatelessWidget {
  const BookingSuccessPage({super.key, required this.payload});
  final BookingSuccessPageNavDate payload;
  @override
  Widget build(BuildContext context) {
    final String timeSchedule = DateFormat('dd MMM yyyy')
        .format(DateTime.parse(payload.date ?? '2024-07-14T10:06:47.842Z'));
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/success-blue.json',
              height: 240,
              width: 240,
            ),
            const SizedBox(
              height: 22,
            ),
            Text(
              'Appointment Confirmed',
              style: GlobalStyles.pSize20.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 21,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              timeSchedule,
              style: GlobalStyles.pSize20.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 21,
              ),
            ),
            const SizedBox(
              height: 90,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
              ),
              child: Text(
                'We’ll send you a notification  before the appointment to remind you',
                style: GlobalStyles.pSize20.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              height: 48,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0),
              child: PrimaryButton(
                onPressed: () {
                  Navigator.popAndPushNamed(
                    context,
                    RouteNames.activitiesPage,
                  );
                },
                label: 'Take me to Appointments',
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
              ),
              child: SecondaryButton(
                  label: 'Chat with service provider',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatPage(
                          payload: ChatPageNavigationData(
                            receiverId: payload.serviceProviderId,
                            receiverName: payload.providerName,
                          ),
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    ));
  }
}
