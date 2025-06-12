import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/review/review_model.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ServiceReviewsPage extends StatelessWidget {
  const ServiceReviewsPage({super.key, this.businessId});
  final String? businessId;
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
      body: BaseViewModel<ReviewVm>(
          onModelReady: (model) => model.getBusinessReviews(
                businessId.toString(),
              ),
          builder: (context, model, child) {
            if (model.isBusy) {
              return const Padding(
                padding: EdgeInsets.only(top: 70),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            double totalRate = model.reviews!
                .fold(0, (sum, element) => sum + (element.rate ?? 0));
            return Padding(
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
                    initialRating: totalRate / model.reviews!.length,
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
                        '${totalRate / model.reviews!.length}',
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
                        model.reviews!.length > 1
                            ? '${model.reviews!.length} review'
                            : '${model.reviews!.length} reviews',
                        style: GlobalStyles.pSize16,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 56,
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: model.reviews!.length,
                      itemBuilder: (_, i) {
                        ReviewList? review = model.reviews![i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 48.0),
                          child: ReviewsCard(
                            firstName: review.appointment?.user?.firstName,
                            lastName: review.appointment?.user?.lastName,
                            image: review.appointment?.user?.image,
                            message: review.message,
                            datePosted: DateFormat('d MMM yyyy hh:mma')
                                .format(DateTime.parse('${review.createdAt}')),
                            ratings: double.parse('${review.rate}'),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            );
          }),
    ));
  }
}
