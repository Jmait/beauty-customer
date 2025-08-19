import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class ServiceDetailsPage extends StatefulWidget {
  const ServiceDetailsPage({super.key, this.businessId});
  final String? businessId;
  @override
  State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
}

class _ServiceDetailsPageState extends State<ServiceDetailsPage>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    List<String> servicesCategoryIds = [];
    List<ServicesOrderJson> servicesOrdered = [];
    return SafeArea(
      child: Scaffold(
        body: BaseViewModel<BusinessDetailsVm>(onModelReady: (model) {
          WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            model.getBusinessDetails(widget.businessId);
            // print(widget.businessId);
          });
        }, builder: (context, model, child) {
          if (model.isBusy) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (model.businessDetails == null && model.isBusy == false) {
            // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
            //   ScaffoldMessenger.of(context).showSnackBar(
            //     SnackBar(
            //       backgroundColor: Colors.red,
            //       content: Text(
            //         'Internal server error',
            //         style: GlobalStyles.pSize12,
            //       ),
            //     ),
            //   );
            // });
            // Navigator.pop(context);
          }
          final String openingTime = DateFormat.jm().format(
              DateTime.parse(model.openingTime ?? '2024-07-14T13:06:47.842Z'));
          final String closingTime = DateFormat.jm().format(
              DateTime.parse(model.closingTime ?? '2024-07-14T10:06:47.842Z'));
          final TabController tabController =
              TabController(length: model.serviceCategory!.length, vsync: this);
          return Stack(
            alignment: AlignmentDirectional.bottomEnd,
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CarouselSlider.builder(
                          itemCount:
                              model.businessDetails?.data?.imagePath?.length ??
                                  0,
                          options: CarouselOptions(
                              height: 274,
                              aspectRatio: 1.0,
                              viewportFraction: 1.0,
                              enableInfiniteScroll: false,
                              onPageChanged: (index, reason) {
                                // _current = index;
                              }),
                          itemBuilder: (BuildContext context, int itemIndex,
                                  int pageViewIndex) =>
                              Container(
                            height: 274,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: CachedNetworkImageProvider(
                                  '${model.businessDetails?.data?.imagePath?[itemIndex]}',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: CachedNetworkImage(
                              imageUrl:
                                  '${model.businessDetails?.data?.imagePath?[itemIndex]}',
                              placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) =>
                                  const Center(child: Icon(Icons.error)),
                              fit: BoxFit.cover,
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
                            '${model.businessName}',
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
                                    '${model.totalReviews}',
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
                                    ('(${model.totalBookings})'),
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
                                    'Opens from $openingTime to $closingTime',
                                    style: GlobalStyles.pSize14,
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
                                  '${model.businessAddress}',
                                  style: GlobalStyles.pSize16.copyWith(
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 14.0,
                              ),
                              GestureDetector(
                                onTap: () {
                                  model.getBusinessDirection(
                                    model.businessDetails?.data?.location1
                                            ?.coordinates?[0] ??
                                        7.621111,
                                    model.businessDetails?.data?.location1
                                            ?.coordinates?[1] ??
                                        5.221389,
                                  );
                                },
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
                      controller: tabController,
                      tabs: List.generate(
                        model.serviceCategory!.length,
                        (index) => Text(
                          '${model.serviceCategory?[index].service}',
                          style: GlobalStyles.pSize16,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 48.0,
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: TabBarView(
                          controller: tabController,
                          children: List.generate(model.serviceCategory!.length,
                              (index) {
                            return BaseViewModel<BusinessServiceByCategoryVm>(
                                onModelReady: (smodel) {
                              if (servicesOrdered.isEmpty) {
                                smodel.emptyCart();
                              }
                              WidgetsBinding.instance
                                  .addPostFrameCallback((timeStamp) {
                                smodel.getBusinessServicesByCategory(
                                    widget.businessId,
                                    model.serviceCategory?[index].id);
                              });
                            }, builder: (context, smodel, child) {
                              return GridView.builder(
                                  itemCount: smodel.isBusy
                                      ? 1
                                      : smodel.service?.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    childAspectRatio:
                                        smodel.isBusy ? 4 / 3 : 191 / 122,
                                    crossAxisCount: smodel.isBusy ? 1 : 2,
                                  ),
                                  itemBuilder: (_, i) {
                                    if (smodel.isBusy) {
                                      return const SizedBox(
                                        height: 30,
                                        width: 10,
                                        child: Center(
                                            child: CircularProgressIndicator()),
                                      );
                                    }
                                    final service = smodel.service![i];
                                    ServicesOrderJson servicesOrderJson =
                                        ServicesOrderJson(
                                      serviceName: service.name,
                                      price: service.price,
                                      serviceId: service.id,
                                    );
                                    return Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: ServiceListingCard(
                                        isSelected: smodel.serviceSelected
                                            .contains(servicesOrderJson),
                                        onTap: () {
                                          if (servicesOrdered.isEmpty) {
                                            smodel.addToCart(servicesOrderJson);
                                            servicesOrdered
                                                .add(ServicesOrderJson(
                                              duration: service.duration,
                                              serviceName: service.name,
                                              price: service.price,
                                              serviceId: service.id,
                                            ));
                                            return;
                                          }
                                          if (servicesOrdered.isNotEmpty &&
                                              !smodel.serviceSelected.contains(
                                                  servicesOrderJson)) {
                                            smodel.addToCart(servicesOrderJson);
                                            servicesOrdered
                                                .add(ServicesOrderJson(
                                              duration: service.duration,
                                              serviceName: service.name,
                                              price: service.price,
                                              serviceId: service.id,
                                            ));
                                          } else {
                                            smodel.removeFromCart(
                                              servicesOrderJson,
                                            );
                                            servicesOrdered.remove(
                                              servicesOrderJson,
                                            );
                                          }
                                        },
                                        duration: service.duration.toString(),
                                        name: service.name,
                                        price:
                                            service.price!.toStringAsFixed(2),
                                      ),
                                    );
                                  });
                            });
                          })),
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
                    BaseViewModel<ReviewVm>(onModelReady: (rModel) {
                      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                        rModel.getBusinessReviews(widget.businessId.toString());
                      });
                    }, builder: (context, model, child) {
                      if (model.reviews!.isEmpty) {
                        return Center(
                          child: Text(
                            'No review available yet',
                            style: GlobalStyles.pSize16,
                          ),
                        );
                      }
                      return Column(
                        children: [
                          Column(
                            children: List.generate(
                              model.reviews!.length,
                              (i) => Padding(
                                padding: const EdgeInsets.only(
                                    left: 16.0, bottom: 48.0),
                                child: ReviewsCard(
                                  ratings:
                                      double.parse('${model.reviews?[i].rate}'),
                                  datePosted: DateFormat('d MMM yyyy hh:mma')
                                      .format(DateTime.parse(
                                          '${model.reviews?[i].createdAt}')),
                                  message: model.reviews?[i].message,
                                  firstName: model
                                      .reviews?[i].appointment?.user?.firstName,
                                  image: model
                                      .reviews?[i].appointment?.user?.image,
                                  lastName: model
                                      .reviews?[i].appointment?.user?.lastName,
                                ),
                              ),
                            ).take(7).toList(),
                          ),
                          SecondaryButton(
                              label: 'View All',
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteNames.serviceReviewsPage,
                                  arguments: widget.businessId,
                                );
                              }),
                        ],
                      );
                    }),
                    const SizedBox(
                      height: 80,
                    ),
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
                    const SizedBox(
                      height: 16.0,
                    ),
                    BaseViewModel<SimilarBusinessVm>(onModelReady: (sM) {
                      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                        sM.getAllBusiness(null, false, servicesCategoryIds);
                      });
                    }, builder: (context, model, child) {
                      if (model.businessListing!.isEmpty) {
                        return Center(child: Text('No smilar stores', style: GlobalStyles.pSize14,),);
                      }
                      return Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: SizedBox(
                          height: 322,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: model.businessListing!.length,
                            itemBuilder: (context, i) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 22.0),
                                child: VendorListingCard(
                                  businessName: model.businessListing?[i].name,
                                  image:
                                      model.businessListing?[i].imagePath?[0],
                                  bookingCount:
                                      model.businessListing?[i].bookingCount,
                                  address: model.businessListing?[i].address1,
                                  totalReview:
                                      model.businessListing?[i].totalReview,
                                  usePlain: true,
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ServiceDetailsPage(
                                          businessId:
                                              model.businessListing?[i].id,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Container(
                color: Colors.white,
                child: Row(
                  children: [
                    // Padding(
                    //   padding: const EdgeInsets.all(16.0),
                    //   child: Text(
                    //     '$numberOfServicesAvailable  ${numberOfServicesAvailable < 2 ? 'Service' : 'Services'} available',
                    //     style: GlobalStyles.pSize14.copyWith(
                    //       color: const Color(0xFF555555),
                    //     ),
                    //   ),
                    // ),
                    const Expanded(child: SizedBox()),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: 156,
                        child: PrimaryButton(
                          onPressed: () {
                            if (servicesOrdered.isNotEmpty) {
                              Navigator.pushNamed(
                                context,
                                RouteNames.serviceBookingPage,
                                arguments: servicesOrdered,
                              );
                            } else {
                              ToastUtil.showToast(
                                context,
                                'Please select at least one service',
                              );
                            }
                          },
                          label: 'Book now',
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          );
        }),
      ),
    );
  }
}
