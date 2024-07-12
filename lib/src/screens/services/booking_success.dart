import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class BookingSuccessPage extends StatelessWidget {
  const BookingSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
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
            '26 SEP 2023, 9:15 AM',
            style: GlobalStyles.pSize20.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 21,
            ),
          ),
          const SizedBox(
            height: 104,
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
                onPressed: () {}, label: 'Take me to Appointments'),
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
                  Navigator.pop(context);
                }),
          )
        ],
      ),
    ));
  }
}
