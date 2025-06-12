import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';

import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key, this.myId});
  final String? myId;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reviews',
                    style: GlobalStyles.h25.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                ],
              ),
              BaseViewModel<ReviewVm>(onModelReady: (model) async {
                await model.getMyReviews('$myId');
              }, builder: (context, model, child) {
                if (model.isBusy) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 48.0),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (model.reviews!.isEmpty) {
                  return Column(
                    children: [
                      Center(
                        child: SvgPicture.asset(
                          SvgIcons.noRating,
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Text(
                        'You haven’t given any reviews yet',
                        style: GlobalStyles.pSize20,
                      )
                    ],
                  );
                }
                return Expanded(
                  child: ListView.builder(
                      itemCount: model.reviews!.length,
                      itemBuilder: (context, index) {
                        final review = model.reviews![index];
                        final String? date = DateFormat('d MMM yyyy')
                            .format(DateTime.parse('${review.createdAt}'));
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 40.0),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            width: 394,
                            height: 119,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xFFABABAB),
                              ),
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: RatingBar.builder(
                                        initialRating:
                                            double.parse('${review.rate}'),
                                        minRating: 1,
                                        itemSize: 16,
                                        direction: Axis.horizontal,
                                        allowHalfRating: true,
                                        itemCount: 5,
                                        itemPadding: const EdgeInsets.symmetric(
                                            horizontal: 4.0),
                                        itemBuilder: (context, _) => const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        onRatingUpdate: (rating) {},
                                      ),
                                    ),
                                    Expanded(
                                      child: Text('Your review-$date'),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Text('${review.appointment?.business!.name}'),
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  '${review.appointment?.business!.address1}',
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
