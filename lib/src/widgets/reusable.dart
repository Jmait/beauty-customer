import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';

class AppointmentTimeCard extends StatelessWidget {
  const AppointmentTimeCard(
      {super.key,
      this.onTap,
      required this.cardIndex,
      required this.time,
      required this.timeIndex});
  final Function()? onTap;
  final int cardIndex;
  final int timeIndex;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 41,
          width: 80,
          padding: const EdgeInsets.only(
            left: 16.0,
            bottom: 10.0,
            top: 10.0,
            right: 0.0,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: const Color(0xFF0B0C0C),
            ),
            borderRadius: BorderRadius.circular(40.0),
            color:
                timeIndex == cardIndex ? const Color(0xFF031624) : Colors.white,
          ),
          child: Text(
            time,
            style: GlobalStyles.pSize16.copyWith(
              color: timeIndex == cardIndex ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class ServicesBookedCard extends StatelessWidget {
  const ServicesBookedCard({
    super.key,
    this.serviceName,
    this.price,
    this.serviceId,
    this.time,
    this.showTime = false,
  });
  final String? serviceName;
  final num? price;
  final String? serviceId;
  final String? time;
  final bool showTime;
  @override
  Widget build(BuildContext context) {
    final String timeSchedule = DateFormat.jm()
        .format(DateTime.parse(time ?? '2024-07-14T10:06:47.842Z'));
    return Container(
      height: 98,
      width: 396,
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5FA),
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
                '$serviceName',
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Expanded(child: SizedBox()),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\u20A6$price',
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w500,
                      fontFamilyFallback: ['sans-serif'],
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    showTime ? '$timeSchedule' : '',
                    // '8:30 am - 9:25am',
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

class ServiceListingCard extends StatelessWidget {
  const ServiceListingCard({
    super.key,
    this.name,
    this.price,
    this.duration,
    this.onTap,
    this.isSelected = false,
  });
  final String? name;
  final String? price;
  final String? duration;
  final bool isSelected;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    double hours = int.parse('$duration') / 60;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: double.infinity,
        width: 191,
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.grey.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: const Color(0xFFABABAB),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Text(
                '$name',
                style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w600, color: Color(0xFFF0B0C0C)),
              ),
            ),
            const SizedBox(
              height: 4.0,
            ),
            Flexible(
              child: Text(
                '${hours.toInt()}h',
                style: GlobalStyles.pSize16,
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),
            Flexible(
              // height: 21,
              child: Text(
                'NGN $price',
                style: GlobalStyles.pSize16,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ReviewsCard extends StatelessWidget {
  const ReviewsCard({
    super.key,
    this.message,
    this.firstName,
    this.lastName,
    this.datePosted,
    this.ratings = 1,
    this.image,
  });
  final String? message;
  final String? firstName;
  final String? lastName;
  final double ratings;
  final String? datePosted;
  final String? image;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileImage(
              height: 66,
              width: 66,
              imageUrl: image,
            ),
            const SizedBox(
              width: 16.0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$lastName $firstName',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  '$datePosted',
                  style: GlobalStyles.pSize16,
                )
              ],
            )
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        RatingBar.builder(
          initialRating: ratings,
          minRating: ratings,
          itemSize: 16,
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
          height: 16,
        ),
        Text(
          '$message',
          style: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0B0C0C),
          ),
        ),
      ],
    );
  }
}
