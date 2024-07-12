import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/page_navigation_vm.dart';
import 'package:beauty_connect_customer/src/screens/activity/appointment.dart';
import 'package:beauty_connect_customer/src/screens/chats/contacts.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/screens/search/search_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class HomePageNavigation extends StatelessWidget {
  const HomePageNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<PageNavigationViewModel>(context);
    final int pageIndex = viewModel.currentIndex;
    const List<Widget> pages = [
      HomePage(),
      SearchPage(),
      AppointmentPage(),
      ChatContactPage()
    ];
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding:
              const EdgeInsets.only(bottom: 30.0, top: 30, left: 40, right: 40),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              BottomNavBarIcon(
                onTap: () {
                  viewModel.setCurrentIndex = 0;
                },
                iconLabel: 'Home',
                iconName: pageIndex == 0 ? SvgIcons.homeColored : SvgIcons.home,
                textColor: pageIndex == 0
                    ? GlobalStyles.primaryColorOne
                    : Colors.black,
              ),
              const Expanded(child: SizedBox()),
              BottomNavBarIcon(
                onTap: () {
                  viewModel.setCurrentIndex = 1;
                },
                iconLabel: 'Search',
                iconName:
                    pageIndex == 1 ? SvgIcons.searchColored : SvgIcons.search,
                textColor: pageIndex == 1
                    ? GlobalStyles.primaryColorOne
                    : Colors.black,
              ),
              const Expanded(child: SizedBox()),
              BottomNavBarIcon(
                onTap: () {
                  viewModel.setCurrentIndex = 2;
                },
                iconLabel: 'Activity',
                iconName: pageIndex == 2
                    ? SvgIcons.calendarColored
                    : SvgIcons.calendar,
                textColor: pageIndex == 2
                    ? GlobalStyles.primaryColorOne
                    : Colors.black,
              ),
              const Expanded(child: SizedBox()),
              BottomNavBarIcon(
                onTap: () {
                  viewModel.setCurrentIndex = 3;
                },
                iconLabel: 'Chat',
                iconName: pageIndex == 3 ? SvgIcons.chatColored : SvgIcons.chat,
                textColor: pageIndex == 3
                    ? GlobalStyles.primaryColorOne
                    : Colors.black,
              ),
            ],
          ),
        ),
        body: pages[pageIndex],
      ),
    );
  }
}

class BottomNavBarIcon extends StatelessWidget {
  const BottomNavBarIcon(
      {super.key,
      required this.onTap,
      required this.iconName,
      this.textColor = Colors.black,
      this.iconLabel});
  final Function()? onTap;
  final String? iconLabel;
  final String iconName;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        textDirection: TextDirection.rtl,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: SvgPicture.asset(iconName),
          ),
          Text(
            iconLabel.toString(),
            textAlign: TextAlign.justify,
            style: GlobalStyles.pSize12.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}
