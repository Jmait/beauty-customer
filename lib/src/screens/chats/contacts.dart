import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class ChatContactPage extends StatelessWidget {
  const ChatContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteNames.myProfile);
                    //if user not authenticated take them to login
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
                const ChatContactsEmptyStateCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChatContactsEmptyStateCard extends StatelessWidget {
  const ChatContactsEmptyStateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            SvgIcons.noMessageEmoji,
          ),
        ),
        Text(
          'No Chat Yet',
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
            'When you book an appointment you will be able to chat with the provider here',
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
