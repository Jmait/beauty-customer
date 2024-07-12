import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';

class FeedbackSupportPage extends StatelessWidget {
  const FeedbackSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Feedback And Support',
                  style: GlobalStyles.h25.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                ProfileMoreCard(
                  onTap: () {},
                  cardTitle: 'Rate Beauty Connect in App Store',
                  svgIcons: SvgIcons.star,
                ),
                const SizedBox(
                  height: 24,
                ),
                ProfileMoreCard(
                  onTap: () {},
                  cardTitle: 'Send us an Email',
                  svgIcons: SvgIcons.sms,
                ),
                const SizedBox(
                  height: 80,
                ),
                Text(
                  'Give us feedback to improve Beauty Connect',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  height: 24,
                ),
                TextFormField(
                  maxLines: 8,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 72,
                ),
                PrimaryButton(onPressed: () {}, label: 'Submit Feedback')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
