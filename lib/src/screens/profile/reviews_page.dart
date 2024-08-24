import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ReviewsPage extends StatelessWidget {
  const ReviewsPage({super.key, this.myId});
  final String? myId;
  @override
  Widget build(BuildContext context) {
    print(myId);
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
              BaseViewModel<ReviewVm>(
                  onModelReady: (model) => model.getBusinessReviews('$myId'),
                  builder: (context, model, child) {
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
                      child: ListView.builder(itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 40.0),
                          child: ReviewsCard(),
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
