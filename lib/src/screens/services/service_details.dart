import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';

class ServiceDetailsPage extends StatefulWidget {
  const ServiceDetailsPage({super.key});

  @override
  State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
}

class _ServiceDetailsPageState extends State<ServiceDetailsPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 5, vsync: this);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int _current = 0;
    // final CarouselController _controller = CarouselController();

    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      CarouselSlider.builder(
                        itemCount: 15,
                        options: CarouselOptions(
                            height: 274,
                            aspectRatio: 1.0,
                            viewportFraction: 1.0,
                            enableInfiniteScroll: false,
                            onPageChanged: (index, reason) {
                              _current = index;
                            }),
                        itemBuilder: (BuildContext context, int itemIndex,
                                int pageViewIndex) =>
                            Container(
                          height: 274,
                          width: MediaQuery.of(context).size.width,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/images/carousel_image.png',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 48.0, left: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Container(
                            height: 32,
                            width: 32,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      right: 16.0,
                      bottom: 47.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Desire Spa and massage',
                          style: GlobalStyles.h25.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        Row(
                          children: [
                            Row(
                              children: [
                                Text(
                                  '4.9',
                                  style: GlobalStyles.pSize16.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xFF555555),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4.0,
                                ),
                                SvgPicture.asset(
                                  SvgIcons.star,
                                  height: 16,
                                  width: 16,
                                ),
                                const SizedBox(
                                  width: 4.0,
                                ),
                                Text(
                                  ('(250)'),
                                  style: GlobalStyles.pSize16,
                                ),
                                const SizedBox(
                                  width: 14.0,
                                ),
                                const SizedBox(
                                  height: 8.0,
                                  width: 8.0,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black,
                                  ),
                                ),
                                const SizedBox(
                                  width: 36.0,
                                ),
                                Text(
                                  'Opens from 9am to 5pm',
                                  style: GlobalStyles.pSize16,
                                )
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 8.0,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              height: 22,
                              width: 220,
                              child: Text(
                                '5 Ibrahim street, Osapa London',
                                style: GlobalStyles.pSize16.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 14.0,
                            ),
                            GestureDetector(
                              onTap: () {},
                              child: Text(
                                'Get Directions',
                                style: GlobalStyles.pSize16.copyWith(
                                  color: const Color(0xFFE77817),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      bottom: 24.0,
                    ),
                    child: Text(
                      'Services',
                      style: GlobalStyles.pSize20.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      unselectedLabelStyle: GlobalStyles.pSize16,
                      labelStyle: GlobalStyles.pSize16
                          .copyWith(color: const Color(0xFFE77817)),
                      indicatorColor: const Color(0xFFE77817),
                      controller: _tabController,
                      tabs: [
                        Text(
                          'Full body massage',
                          style: GlobalStyles.pSize16,
                        ),
                        Text(
                          'Scrubs',
                          style: GlobalStyles.pSize16,
                        ),
                        Text(
                          'Facials',
                          style: GlobalStyles.pSize16,
                        ),
                        Text(
                          'Sugar Wax',
                          style: GlobalStyles.pSize16,
                        ),
                        Text(
                          'Body',
                          style: GlobalStyles.pSize16,
                        ),
                      ]),
                  const SizedBox(
                    height: 48.0,
                  ),
                  SizedBox(
                    height: 300,
                    child: TabBarView(controller: _tabController, children: [
                      GridView.builder(
                          itemCount: 6,
                          // physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 191 / 122,
                            crossAxisCount: 2,
                          ),
                          itemBuilder: (_, i) {
                            return ServiceListingCard();
                          }),
                      GridView.builder(
                          itemCount: 6,
                          // physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 191 / 122,
                            crossAxisCount: 2,
                          ),
                          itemBuilder: (_, i) {
                            return ServiceListingCard();
                          }),
                      GridView.builder(
                          itemCount: 6,
                          // physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 191 / 122,
                            crossAxisCount: 2,
                          ),
                          itemBuilder: (_, i) {
                            return ServiceListingCard();
                          }),
                      GridView.builder(
                          itemCount: 6,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 191 / 122,
                            crossAxisCount: 2,
                          ),
                          itemBuilder: (_, i) {
                            return const ServiceListingCard();
                          }),
                      GridView.builder(
                          itemCount: 6,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 191 / 122,
                            crossAxisCount: 2,
                          ),
                          itemBuilder: (_, i) {
                            return const ServiceListingCard();
                          }),
                    ]),
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Text(
                      'Reviews',
                      style: GlobalStyles.h25.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 93,
                  ),
                  Column(children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16.0, bottom: 48.0),
                      child: ReviewsCard(),
                    ),
                    SecondaryButton(
                        label: 'View All',
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            RouteNames.serviceReviewsPage,
                          );
                        }),
                    const SizedBox(
                      height: 80.0,
                    ),
                  ]),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Text(
                      'Similar stores nearby',
                      style: GlobalStyles.pSize20.copyWith(
                        fontSize: 25.92,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: SizedBox(
                      height: 322,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, i) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 22.0),
                            child: VendorListingCard(
                              usePlain: true,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteNames.serviceDetailsPage,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      '80 Services availabla',
                      style: GlobalStyles.pSize14.copyWith(
                        color: const Color(0xFF555555),
                      ),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 156,
                      child: PrimaryButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            RouteNames.serviceBookingPage,
                          );
                        },
                        label: 'Book now',
                      ),
                    ),
                  ),
                ],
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
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 66,
              width: 66,
              child: CircleAvatar(),
            ),
            SizedBox(
              width: 16.0,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Christopher A',
                  style: GlobalStyles.pSize16,
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  '20 Sep 2023 11:10am',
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
          initialRating: 5,
          minRating: 1,
          itemSize: 16,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
          itemBuilder: (context, _) => Icon(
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
          'I enjoyed my experience here, everyone was really nice and proffesional',
          style: GlobalStyles.pSize16.copyWith(
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0B0C0C),
          ),
        ),
      ],
    );
  }
}

class ServiceListingCard extends StatelessWidget {
  const ServiceListingCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16,
        bottom: 16.0,
      ),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: const Color(0xFFABABAB),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Full body wax',
              style: GlobalStyles.pSize16.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(
              height: 4.0,
            ),
            Text(
              '1h 30mins',
              style: GlobalStyles.pSize16,
            ),
            const SizedBox(
              height: 8.0,
            ),
            SizedBox(
              height: 21,
              child: Text(
                'NGN 38,000',
                style: GlobalStyles.pSize16,
              ),
            )
          ],
        ),
      ),
    );
  }
}
