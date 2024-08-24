// import 'package:beauty_connect_customer/constants/route_names.dart';
// import 'package:beauty_connect_customer/constants/styles.dart';
// import 'package:beauty_connect_customer/constants/svg_icons.dart';
// import 'package:beauty_connect_customer/core/model/auth/activies.model.dart';
// import 'package:beauty_connect_customer/core/model/services/business_details.dart';
// import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
// import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
// import 'package:beauty_connect_customer/src/screens/home/home.dart';
// import 'package:beauty_connect_customer/src/widgets/buttons.dart';
// import 'package:beauty_connect_customer/src/widgets/toast.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:carousel_slider/carousel_slider.dart';

// import 'package:flutter/material.dart';

// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:intl/intl.dart';

// class ServiceDetailsPage extends StatefulWidget {
//   const ServiceDetailsPage({super.key, this.businessId});
//   final String? businessId;
//   @override
//   State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
// }

// class _ServiceDetailsPageState extends State<ServiceDetailsPage>
//     with TickerProviderStateMixin {
//   @override
//   Widget build(BuildContext context) {
//     // int _current = 0;
//     // final CarouselController _controller = CarouselController();
//     List<String> servicesCategoryIds = [];
//     List<ServicesOrderJson> servicesOrdered = [];
//     int numberOfServicesAvailable = 0;
//     return SafeArea(
//       child: Scaffold(
//         body: BaseViewModel<BusinessDetailsVm>(onModelReady: (model) {
//           WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//             model.getBusinessDetails(widget.businessId);
//             // print(widget.businessId);
//           });
//         }, builder: (context, model, child) {
//           if (model.isBusy) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           }
//           if (model.businessDetails == null && model.isBusy == false) {
//             Navigator.pop(context);
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(
//                   'Seems you have poor connection',
//                   style: GlobalStyles.pSize12,
//                 ),
//               ),
//             );
//           }
//           final String openingTime = DateFormat.jm().format(
//               DateTime.parse(model.openingTime ?? '2024-07-14T13:06:47.842Z'));
//           final String closingTime = DateFormat.jm().format(
//               DateTime.parse(model.closingTime ?? '2024-07-14T10:06:47.842Z'));
//           final TabController tabController =
//               TabController(length: model.serviceCategory!.length, vsync: this);
//           return Stack(
//             alignment: AlignmentDirectional.bottomEnd,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Stack(
//                     children: [
//                       CarouselSlider.builder(
//                         itemCount:
//                             model.businessDetails?.data?.imagePath?.length ?? 0,
//                         options: CarouselOptions(
//                             height: 274,
//                             aspectRatio: 1.0,
//                             viewportFraction: 1.0,
//                             enableInfiniteScroll: false,
//                             onPageChanged: (index, reason) {
//                               // _current = index;
//                             }),
//                         itemBuilder: (BuildContext context, int itemIndex,
//                                 int pageViewIndex) =>
//                             Container(
//                           height: 274,
//                           width: MediaQuery.of(context).size.width,
//                           decoration: BoxDecoration(
//                             image: DecorationImage(
//                               image: CachedNetworkImageProvider(
//                                 '${model.businessDetails?.data?.imagePath?[itemIndex]}',
//                               ),
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           child: CachedNetworkImage(
//                             imageUrl:
//                                 '${model.businessDetails?.data?.imagePath?[itemIndex]}',
//                             placeholder: (context, url) => const Center(
//                                 child: CircularProgressIndicator()),
//                             errorWidget: (context, url, error) =>
//                                 const Center(child: Icon(Icons.error)),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(top: 48.0, left: 16.0),
//                         child: GestureDetector(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: Container(
//                             height: 32,
//                             width: 32,
//                             decoration: const BoxDecoration(
//                               color: Colors.white,
//                               shape: BoxShape.circle,
//                             ),
//                             child: const Icon(
//                               Icons.arrow_back,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 24,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: 16.0,
//                       right: 16.0,
//                       bottom: 47.0,
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${model.businessName}',
//                           style: GlobalStyles.h25.copyWith(
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 16.0,
//                         ),
//                         Row(
//                           children: [
//                             Row(
//                               children: [
//                                 Text(
//                                   '${model.totalReviews}',
//                                   style: GlobalStyles.pSize16.copyWith(
//                                     fontWeight: FontWeight.w400,
//                                     color: const Color(0xFF555555),
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                   width: 4.0,
//                                 ),
//                                 SvgPicture.asset(
//                                   SvgIcons.star,
//                                   height: 16,
//                                   width: 16,
//                                 ),
//                                 const SizedBox(
//                                   width: 4.0,
//                                 ),
//                                 Text(
//                                   ('(${model.totalBookings})'),
//                                   style: GlobalStyles.pSize16,
//                                 ),
//                                 const SizedBox(
//                                   width: 14.0,
//                                 ),
//                                 const SizedBox(
//                                   height: 8.0,
//                                   width: 8.0,
//                                   child: CircleAvatar(
//                                     backgroundColor: Colors.black,
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                   width: 36.0,
//                                 ),
//                                 Text(
//                                   'Opens from $openingTime to $closingTime',
//                                   style: GlobalStyles.pSize14,
//                                 )
//                               ],
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 8.0,
//                         ),
//                         Row(
//                           children: [
//                             SizedBox(
//                               height: 22,
//                               width: 220,
//                               child: Text(
//                                 '${model.businessAddress}',
//                                 style: GlobalStyles.pSize16.copyWith(
//                                   fontWeight: FontWeight.w400,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 14.0,
//                             ),
//                             GestureDetector(
//                               onTap: () {},
//                               child: Text(
//                                 'Get Directions',
//                                 style: GlobalStyles.pSize16.copyWith(
//                                   color: const Color(0xFFE77817),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: 16.0,
//                       bottom: 24.0,
//                     ),
//                     child: Text(
//                       'Services',
//                       style: GlobalStyles.pSize20.copyWith(
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   TabBar(
//                     isScrollable: true,
//                     tabAlignment: TabAlignment.start,
//                     unselectedLabelStyle: GlobalStyles.pSize16,
//                     labelStyle: GlobalStyles.pSize16
//                         .copyWith(color: const Color(0xFFE77817)),
//                     indicatorColor: const Color(0xFFE77817),
//                     controller: tabController,
//                     tabs: List.generate(
//                       model.serviceCategory!.length,
//                       (index) => Text(
//                         '${model.serviceCategory?[index].service}',
//                         style: GlobalStyles.pSize16,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 48.0,
//                   ),
//                   SizedBox(
//                     // height: MediaQuery.of(context).size.height * 0.3,
//                     child: TabBarView(
//                         controller: tabController,
//                         children: List.generate(model.serviceCategory!.length,
//                             (index) {
//                           return BaseViewModel<BusinessServiceByCategoryVm>(
//                               onModelReady: (smodel) {
//                             WidgetsBinding.instance
//                                 .addPostFrameCallback((timeStamp) {
//                               // model.setIsgettingService(true);
//                               smodel.getBusinessServicesByCategory(
//                                   widget.businessId,
//                                   model.serviceCategory?[index].id);
//                             });
//                           }, builder: (context, smodel, child) {
//                             return GridView.builder(
//                                 itemCount:
//                                     smodel.isBusy ? 1 : smodel.service?.length,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 gridDelegate:
//                                     SliverGridDelegateWithFixedCrossAxisCount(
//                                   childAspectRatio:
//                                       smodel.isBusy ? 4 / 3 : 191 / 122,
//                                   crossAxisCount: smodel.isBusy ? 1 : 2,
//                                 ),
//                                 itemBuilder: (_, i) {
//                                   if (smodel.isBusy) {
//                                     return const SizedBox(
//                                       height: 30,
//                                       width: 10,
//                                       child: Center(
//                                           child: CircularProgressIndicator()),
//                                     );
//                                   }
//                                   final service = smodel.service![i];
//                                   ServicesOrderJson servicesOrderJson =
//                                       ServicesOrderJson(
//                                     serviceName: service.name,
//                                     price: service.price,
//                                     serviceId: service.id,
//                                   );
//                                   return Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: ServiceListingCard(
//                                       onTap: () {
//                                         if (servicesOrdered.isEmpty) {
//                                           servicesOrdered.add(ServicesOrderJson(
//                                             duration: service.duration,
//                                             serviceName: service.name,
//                                             price: service.price,
//                                             serviceId: service.id,
//                                           ));
//                                         }
//                                         if (servicesOrdered.isNotEmpty &&
//                                             !servicesOrdered
//                                                 .contains(servicesOrderJson)) {
//                                           servicesOrdered.add(ServicesOrderJson(
//                                             duration: service.duration,
//                                             serviceName: service.name,
//                                             price: service.price,
//                                             serviceId: service.id,
//                                           ));
//                                         }
//                                       },
//                                       duration: service.duration.toString(),
//                                       name: service.name,
//                                       price: service.price!.toStringAsFixed(2),
//                                     ),
//                                   );
//                                 });
//                           });
//                         })),
//                   ),
//                   const SizedBox(
//                     height: 80,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 16.0),
//                     child: Text(
//                       'Reviews',
//                       style: GlobalStyles.h25.copyWith(
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 93,
//                   ),
//                   BaseViewModel<ReviewVm>(onModelReady: (rModel) {
//                     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//                       rModel.getBusinessReviews(widget.businessId.toString());
//                     });
//                   }, builder: (context, model, child) {
//                     if (model.reviews!.isEmpty) {
//                       return Center(
//                         child: Text(
//                           'No review available yet',
//                           style: GlobalStyles.pSize16,
//                         ),
//                       );
//                     }
//                     return Column(
//                       children: [
//                         Column(
//                             children: List.generate(
//                           model.reviews!.length,
//                           (i) => Padding(
//                             padding:
//                                 const EdgeInsets.only(left: 16.0, bottom: 48.0),
//                             child: ReviewsCard(
//                               ratings:
//                                   double.parse('${model.reviews?[i].rate}'),
//                               datePosted: DateFormat('d MMM yyyy hh:mma')
//                                   .format(DateTime.parse(
//                                       '${model.reviews?[i].createdAt}')),
//                               message: model.reviews?[i].message,
//                               firstName: model.reviews?[i].user?.firstName,
//                               lastName: model.reviews?[i].user?.lastName,
//                             ),
//                           ),
//                         )),
//                         SecondaryButton(
//                             label: 'View All',
//                             onPressed: () {
//                               Navigator.pushNamed(
//                                 context,
//                                 RouteNames.serviceReviewsPage,
//                               );
//                             }),
//                       ],
//                     );
//                   }),
//                   const SizedBox(
//                     height: 80,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(left: 16.0),
//                     child: Text(
//                       'Similar stores nearby',
//                       style: GlobalStyles.pSize20.copyWith(
//                         fontSize: 25.92,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 16.0,
//                   ),
//                   BaseViewModel<SimilarBusinessVm>(onModelReady: (sM) {
//                     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//                       sM.getAllBusiness(null, false, servicesCategoryIds);
//                     });
//                   }, builder: (context, model, child) {
//                     return Padding(
//                       padding: const EdgeInsets.only(left: 16.0),
//                       child: SizedBox(
//                         height: 322,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: model.businessListing!.length,
//                           itemBuilder: (context, i) {
//                             return Padding(
//                               padding: const EdgeInsets.only(right: 22.0),
//                               child: VendorListingCard(
//                                 businessName: model.businessListing?[i].name,
//                                 image: model.businessListing?[i].imagePath?[0],
//                                 bookingCount:
//                                     model.businessListing?[i].bookingCount,
//                                 address: model.businessListing?[i].address1,
//                                 totalReview:
//                                     model.businessListing?[i].totalReview,
//                                 usePlain: true,
//                                 onTap: () {
//                                   Navigator.pushReplacement(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => ServiceDetailsPage(
//                                         businessId:
//                                             model.businessListing?[i].id,
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//               Container(
//                 color: Colors.white,
//                 child: Row(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Text(
//                         '$numberOfServicesAvailable  ${numberOfServicesAvailable < 2 ? 'Service' : 'Services'} available',
//                         style: GlobalStyles.pSize14.copyWith(
//                           color: const Color(0xFF555555),
//                         ),
//                       ),
//                     ),
//                     const Expanded(child: SizedBox()),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: SizedBox(
//                         width: 156,
//                         child: PrimaryButton(
//                           onPressed: () {
//                             if (servicesOrdered.isNotEmpty) {
//                               Navigator.pushNamed(
//                                 context,
//                                 RouteNames.serviceBookingPage,
//                                 arguments: servicesOrdered,
//                               );
//                             } else {
//                               ToastUtil.showToast(
//                                 context,
//                                 'Please select at least one service',
//                               );
//                             }
//                           },
//                           label: 'Book now',
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           );
//         }),
//       ),
//     );
//   }
// }



// class ServiceListingCard extends StatelessWidget {
//   const ServiceListingCard({
//     super.key,
//     this.name,
//     this.price,
//     this.duration,
//     this.onTap,
//   });
//   final String? name;
//   final String? price;
//   final String? duration;
//   final Function()? onTap;
//   @override
//   Widget build(BuildContext context) {
//     double hours = int.parse('$duration') / 60;
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: double.infinity,
//         padding: const EdgeInsets.all(8.0),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.0),
//           border: Border.all(
//             color: const Color(0xFFABABAB),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Flexible(
//               child: Text(
//                 '$name',
//                 style: GlobalStyles.pSize16.copyWith(
//                     fontWeight: FontWeight.w600, color: Color(0xFFF0B0C0C)),
//               ),
//             ),
//             const SizedBox(
//               height: 4.0,
//             ),
//             Flexible(
//               child: Text(
//                 '${hours.toInt()}h',
//                 style: GlobalStyles.pSize16,
//               ),
//             ),
//             const SizedBox(
//               height: 16.0,
//             ),
//             Flexible(
//               // height: 21,
//               child: Text(
//                 'NGN $price',
//                 style: GlobalStyles.pSize16,
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
