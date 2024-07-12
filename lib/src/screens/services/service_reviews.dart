import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/screens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';

class ServiceReviewsPage extends StatelessWidget {
  const ServiceReviewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(
                SvgIcons.closeNoBackground,
                width: 24,
                height: 24,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reviews',
              style: GlobalStyles.h25.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(
              height: 23,
            ),
            RatingBar.builder(
              initialRating: 5,
              minRating: 1,
              itemSize: 20,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {
                print(rating);
              },
            ),
            const SizedBox(
              height: 16.0,
            ),
            Row(
              children: [
                Text(
                  '4.8',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  width: 8.0,
                ),
                const SizedBox(
                  height: 8,
                  width: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.black,
                  ),
                ),
                const SizedBox(
                  width: 8.0,
                ),
                Text(
                  '250 reviews',
                  style: GlobalStyles.pSize16,
                ),
              ],
            ),
            const SizedBox(
              height: 56,
            ),
            Expanded(child: ListView.builder(itemBuilder: (_, i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 48.0),
                child: ReviewsCard(),
              );
            }))
          ],
        ),
      ),
    ));
  }
}
