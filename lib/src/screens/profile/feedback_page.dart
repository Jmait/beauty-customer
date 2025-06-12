import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class FeedbackSupportPage extends StatelessWidget {
  const FeedbackSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? message;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: BaseViewModel<ReviewVm>(builder: (context, model, child) {
            return Padding(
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
                    height: 20,
                  ),
                  ProfileMoreCard(
                    onTap: () {
                      sendEmail();
                    },
                    cardTitle: 'Send us an Email',
                    svgIcons: SvgIcons.sms,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'How was your experience using Beauty Connect?',
                    style: GlobalStyles.pSize16,
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      model.emojiIndex == 0
                          ? InkWell(
                              onTap: () {
                                model.selectedEmoji(0);
                              },
                              child: SvgPicture.asset(SvgIcons.badColored))
                          : InkWell(
                              onTap: () {
                                model.selectedEmoji(0);
                              },
                              child: SvgPicture.asset(SvgIcons.bad)),
                      model.emojiIndex == 1
                          ? InkWell(
                              onTap: () {
                                model.selectedEmoji(1);
                              },
                              child: SvgPicture.asset(SvgIcons.neutralColored))
                          : InkWell(
                              onTap: () {
                                model.selectedEmoji(1);
                              },
                              child: SvgPicture.asset(SvgIcons.neutral)),
                      model.emojiIndex == 2
                          ? InkWell(
                              onTap: () {
                                model.selectedEmoji(2);
                              },
                              child: InkWell(
                                  onTap: () {
                                    model.selectedEmoji(2);
                                  },
                                  child:
                                      SvgPicture.asset(SvgIcons.goodColored)))
                          : InkWell(
                              onTap: () {
                                model.selectedEmoji(2);
                              },
                              child: SvgPicture.asset(SvgIcons.good)),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Container(
                    width: double.infinity,
                    height: 8.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFE85454),
                          Color(0xFF4AE362),
                          Color(0xFF6EC9DD)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey, width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: model.selectedFeedbackTypeDisplay,
                        items:
                            model.feedbackTypes.keys.map((String displayText) {
                          return DropdownMenuItem<String>(
                            value: displayText,
                            child: Text(
                              displayText,
                              style: GlobalStyles.pSize16,
                            ),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          model.setSelectedFeedbackTypeDisplay(
                            newValue.toString(),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Please tell us more in a few words',
                    style: GlobalStyles.pSize16,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    maxLines: 4,
                    onChanged: (v) {
                      message = v;
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  PrimaryButton(
                    onPressed: () async {
                      if (message == null || message!.isEmpty) {
                        return ToastUtil.showToast(
                          context,
                          'Please write a feeback message',
                        );
                      }
                      ApiResponse res = await model.sendFeedBack(
                        model.selectedFeedbackTypeValue,
                        model.emojiIndex,
                        message,
                      );
                      if (res.isSuccess == true) {
                        Navigator.pop(context);
                        ToastUtil.showToast(
                          context,
                          res.message.toString(),
                          isError: false,
                        );
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Submit Feedback',
                  )
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

Future<void> sendEmail() async {
  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: 'no-reply@beautyconnect.com', // Replace with the recipient email
    // queryParameters: {
    //   'subject': 'Example Subject',  // Replace with the subject
    //   'body': 'Hello, this is an email body',  // Replace with the email body
    // },
  );

  // Check if the email app can be launched
  if (await canLaunchUrl(emailLaunchUri)) {
    await launchUrl(emailLaunchUri);
  } else {
    throw 'Could not launch email';
  }
}
