import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/apis/services/services_api.dart';
import 'package:beauty_connect_customer/core/model/review/review_model.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/model/services/categories.dart';
import 'package:beauty_connect_customer/core/model/services/search_result.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/get_vendors_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/activity/appointment.dart';
import 'package:beauty_connect_customer/src/screens/auth/login/login_page.dart';
import 'package:beauty_connect_customer/src/screens/profile/main_profile.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import 'package:flutter_svg/svg.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
          child: SingleChildScrollView(
            child: BaseViewModel<GetVendorsViewmodel>(
                builder: (context, vmodel, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BaseViewModel<AuthViewModel>(onModelReady: (model) async {
                    model.profile().then((response) => {
                          if (response.message!.contains('Unauthorized') &&
                              context.mounted)
                            {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginPage(),
                                ),
                                (route) => false,
                              )
                            }
                          else
                            {
                              model
                                  .getServiceForReviewOrComplain(
                                      model.myId.toString())
                                  .then((value) {
                                final reviewData =
                                    value.data as List<AwaitingReviewData>;
                                if (value.isSuccess == true &&
                                    reviewData.isNotEmpty) {
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((timeStamp) {
                                    showModalBottomSheet(
                                        backgroundColor: Colors.white,
                                        isDismissible: true,
                                        context: context,
                                        builder: (context) {
                                          return SizedBox(
                                            width: double.infinity,
                                            child: Column(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                    top: 48.0,
                                                    bottom: 16.0,
                                                  ),
                                                  child: ProfileImage(
                                                    height: 72,
                                                    width: 72,
                                                    imageUrl: reviewData[0]
                                                        .business!
                                                        .imagePath?[0],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                Text(
                                                  '${reviewData[0].business!.name}',
                                                  style: GlobalStyles.pSize16
                                                      .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                const Padding(
                                                  padding: EdgeInsets.only(
                                                      bottom: 48.0, top: 40),
                                                  child: Divider(
                                                    thickness: 1.5,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                Text(
                                                  'Did you complete your service with this store?',
                                                  style: GlobalStyles.pSize16
                                                      .copyWith(
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                    top: 40,
                                                    left: 39.0,
                                                    right: 30,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      SecondaryButton(
                                                        label: 'Yes',
                                                        width: 139,
                                                        onPressed: () {
                                                          showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              context: context,
                                                              backgroundColor:
                                                                  Colors.white,
                                                              builder:
                                                                  (context) {
                                                                return Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .only(
                                                                    bottom: MediaQuery.of(
                                                                            context)
                                                                        .viewInsets
                                                                        .bottom,
                                                                  ),
                                                                  child:
                                                                      SingleChildScrollView(
                                                                    child:
                                                                        ReviewModalBox(
                                                                      appointmentId:
                                                                          reviewData[0]
                                                                              .id,
                                                                    ),
                                                                  ),
                                                                );
                                                              });
                                                        },
                                                      ),
                                                      const SizedBox(
                                                        width: 32,
                                                      ),
                                                      SecondaryButton(
                                                        label: 'No',
                                                        borderColor:
                                                            const Color(
                                                                0xFF840B0B),
                                                        textColor: const Color(
                                                            0xFF840B0B),
                                                        width: 139,
                                                        onPressed: () {
                                                          showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              context: context,
                                                              builder:
                                                                  (context) {
                                                                return Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          bottom:
                                                                              MediaQuery.of(
                                                                    context,
                                                                  ).viewInsets.bottom),
                                                                  child:
                                                                      SingleChildScrollView(
                                                                    child:
                                                                        CompalainModalBox(
                                                                      appointmentId:
                                                                          reviewData[0]
                                                                              .id,
                                                                    ),
                                                                  ),
                                                                );
                                                              });
                                                        },
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        });
                                  });
                                }
                              })
                            }
                        });
                  }, builder: (context, model, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppCustomHeader(
                          title: 'Hello ${model.firstName}',
                        ),
                        const SizedBox(
                          height: 32,
                        ),

                        ///This will be changed to network images(if is going to be graphicss)
                        Image.asset('assets/images/announcement.png'),
                      ],
                    );
                  }),
                  const SizedBox(
                    height: 56,
                  ),
                  SizedBox(
                    height: 45,
                    width: double.infinity,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        BreadCumbButton(
                          label: 'Closest to you',
                          onTap: () {
                            vmodel.setCrumbType = CrumbType.cY.name;
                          },
                          isSelected: vmodel.crumbType == CrumbType.cY.name,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        BreadCumbButton(
                          label: 'Highest rated',
                          onTap: () {
                            vmodel.setCrumbType = CrumbType.hV.name;
                          },
                          isSelected: vmodel.crumbType == CrumbType.hV.name,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        BreadCumbButton(
                          label: 'Most visited',
                          onTap: () {
                            vmodel.setCrumbType = CrumbType.mV.name;
                          },
                          isSelected: vmodel.crumbType == CrumbType.mV.name,
                        ),
                      ],
                    ),
                  ),
                  BaseViewModel<ServiceApiVm>(
                      onModelReady: (model) {
                         model.getSponsoredBusiness();
                         }
                         ,
                      builder: (context, model, child) {
                        if (model.isBusy) {
                          return const Padding(
                            padding: EdgeInsets.only(top: 56.0),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }

                        if (model.sponsored!.isNotEmpty) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 56,
                              ),
                              Text(
                                'Sponsored',
                                style: GlobalStyles.pSize20.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              SizedBox(
                                height: 322,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: model.sponsored!.length,
                                  itemBuilder: (context, i) {
                                    return Padding(
                                      padding:
                                          const EdgeInsets.only(right: 22.0),
                                      child: VendorListingCard(
                                        businessName: model.sponsored?[i].name,
                                        image:
                                            model.sponsored?[i].imagePath?[0],
                                        totalReview:
                                            model.sponsored?[i].totalReview,
                                        address: model.sponsored?[i].address1,
                                        bookingCount:
                                            model.sponsored?[i].bookingCount,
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
                            ],
                          );
                        } else {
                          return Center();
                        }
                      }),
                  const SizedBox(
                    height: 56,
                  ),
                  Text(
                    vmodel.crumbType == CrumbType.cY.name
                        ? 'Closest to you'
                        : vmodel.crumbType == CrumbType.mV.name
                            ? 'Most visited'
                            : 'Highest rated',
                    style: GlobalStyles.pSize20.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 21,
                      color: GlobalStyles.primaryColorOne,
                    ),
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  SizedBox(
                    height: 322,
                    child: BaseViewModel<ServiceApiVm>(onModelReady: (model) {
                      model.getAllBusiness(
                          getApiParams(vmodel.crumbType), false, []);
                    }, builder: (context, model, child) {
                      vmodel.addListener(() {
                        model.getAllBusiness(
                            getApiParams(vmodel.crumbType), false, []);
                      });
                      if (model.isBusy) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: model.businessListing!.length,
                        itemBuilder: (context, i) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: VendorListingCard(
                              image: model.businessListing?[i].imagePath?[0],
                              bookingCount:
                                  model.businessListing?[i].bookingCount,
                              totalReview:
                                  model.businessListing?[i].totalReview,
                              address: model.businessListing?[i].address1,
                              businessName: model.businessListing?[i].name,
                              onTap: () {
                                Navigator.pushNamed(
                                    context, RouteNames.serviceDetailsPage,
                                    arguments:
                                        '${model.businessListing?[i].id}');
                              },
                            ),
                          );
                        },
                      );
                    }),
                  ),
                  const SizedBox(
                    height: 72,
                  ),
                  Text(
                    'Categories',
                    style: GlobalStyles.pSize20.copyWith(
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  BaseViewModel<ServiceApiVm>(
                      onModelReady: (model) => model.getServiceCategories(),
                      builder: (context, model, child) {
                        if (model.isBusy) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return CategoriesListing(
                          serviceData: model.serviceCategoryData,
                        );
                      })
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
class SafeSvgNetwork extends StatefulWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget placeholder;
  final Widget errorWidget;

   SafeSvgNetwork({
    Key? key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.placeholder = const CircularProgressIndicator(),
    this.errorWidget = const Icon(Icons.error),
  }) : super(key: key);

  @override
  State<SafeSvgNetwork> createState() => _SafeSvgNetworkState();
}

class _SafeSvgNetworkState extends State<SafeSvgNetwork> {
  final Dio dio =  Dio();
    late final Future<Widget> _svgFuture;
  
Future<Widget> _loadSvg() async {
  // print(widget.url);
    if (widget.url.isNotEmpty&&widget.url is String) {
        try {
    final response = await dio.get(widget.url);

    if (response.statusCode == 200 && response.data is String) {
      final svgString = response.data as String;
       if (!svgString.trim().startsWith("<svg")) {
        print("Response is not SVG");
        return widget.errorWidget;
      }

      try {
        // Try parsing just to validate
        return SvgPicture.string(
          svgString,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
        );
      } catch (e) {
        // Invalid SVG -> return fallback
        // print("Invalid SVG: $e");
        return widget.errorWidget;
      }
    } else {
      return widget.errorWidget;
    }
  } catch (e) {
    print("Error loading SVG: $e");
    return widget.errorWidget;
  }

    }else{
      return widget.errorWidget;
    }
}
 @override
  void initState() {
    super.initState();
    _svgFuture = _loadSvg(); 
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _svgFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return widget.placeholder;
        } else if (snapshot.hasData) {
          return snapshot.data!;
        } else {
          return widget.errorWidget;
        }
      },
    );
  }
}

class ReviewModalBox extends StatelessWidget {
  const ReviewModalBox({
    super.key,
    this.appointmentId,
  });
  final String? appointmentId;
  @override
  Widget build(BuildContext context) {
    String? message;
    double rate = 0;
    return Padding(
      padding: const EdgeInsets.only(
        top: 28.0,
        // left: 8.0,
        // right: 8.0,
      ),
      child: BaseViewModel<ServiceApiVm>(builder: (context, model, child) {
        return SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Rate this store',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(
                height: 29,
              ),
              Center(
                child: RatingBar.builder(
                  initialRating: 0,
                  minRating: 1,
                  itemSize: 40,
                  direction: Axis.horizontal,
                  itemCount: 5,
                  itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) => const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    rate = rating;
                  },
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              const Divider(
                thickness: 2.0,
                color: Colors.grey,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 8.0,
                  right: 8.0,
                  top: 8.0,
                ),
                child: Text(
                  'Leave a comment on the store',
                  style: GlobalStyles.pSize16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: TextFormField(
                  maxLines: 3,
                  onChanged: (v) {
                    message = v;
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                child: PrimaryButton(
                  onPressed: () async {
                    ReviewBodyJson body = ReviewBodyJson(
                      appointmentId,
                      'FEEDBACK',
                      message,
                      rate,
                    );
                    ApiResponse res = await model.writeReview(body);
                    if (res.isSuccess == true && context.mounted) {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                      ToastUtil.showToast(
                        context,
                        res.message.toString(),
                        isError: false,
                      );
                    } else {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                      ToastUtil.showToast(context, res.message.toString());
                    }
                  },
                  label: model.isBusy ? 'Please wait...' : 'Submit comment',
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}

class CompalainModalBox extends StatelessWidget {
  const CompalainModalBox({
    super.key,
    this.appointmentId,
  });
  final String? appointmentId;
  @override
  Widget build(BuildContext context) {
    String? message;
    return BaseViewModel<ServiceApiVm>(builder: (context, model, child) {
      return Padding(
        padding: const EdgeInsets.only(
          top: 56.0,
          left: 8.0,
          right: 8.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Submit a complain about  the store',
              style: GlobalStyles.pSize16.copyWith(
                color: const Color(
                  0xFF0B0C0C,
                ),
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),
            TextFormField(
              maxLines: 8,
              onChanged: (v) {
                message = v;
              },
              decoration: InputDecoration(
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            PrimaryButton(
              onPressed: () async {
                ReviewBodyJson body =
                    ReviewBodyJson(appointmentId, 'REPORT', message, 0);
                print(body.toJson());
                ApiResponse res = await model.writeReview(body);
                if (res.isSuccess == true && context.mounted) {
                  print(res.message);
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  ToastUtil.showToast(
                    context,
                    res.message.toString(),
                    isError: false,
                  );
                  return;
                } else {
                  print(res.message);
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  ToastUtil.showToast(
                    context,
                    res.message.toString(),
                    isError: true,
                  );
                }
              },
              label: model.isBusy ? 'Please wait...' : 'Submit comment',
            )
          ],
        ),
      );
    });
  }
}

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    this.imageUrl,
    this.height,
    this.width,
  });

  final String? imageUrl;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      // fallback early
      return LoggedInUserImagePlaceholder(
    
      );
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        height: height ?? 32,
        width: width ?? 32,
        fit: BoxFit.cover,
        errorWidget: (context, url, error) =>
            LoggedInUserImagePlaceholder(),
      ),
    );
  }
}

class CategoriesListing extends StatelessWidget {
  const CategoriesListing({super.key, required this.serviceData});
  final List<ServiceCategoryApiData>? serviceData;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate((serviceData!.length / 2).ceil(), (index) {
        int firstIndex = index * 2;
        int secondIndex = firstIndex + 1;

        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              VendorServicesCategoryCard(
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.searchResult,
                      arguments: SearchParams(
                          searchTerms: serviceData![firstIndex].service,
                          categoryId: serviceData![firstIndex].id));
                },
                svgIcons: serviceData![firstIndex].imagePath,
                label: '${serviceData![firstIndex].service}',
              ),
              const SizedBox(
                width: 10,
              ),
              if (secondIndex < serviceData!.length)
                VendorServicesCategoryCard(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteNames.searchResult,
                      arguments: SearchParams(
                        searchTerms: serviceData![secondIndex].service,
                        categoryId: serviceData![secondIndex].id,
                      ),
                    );
                  },
                  svgIcons: serviceData![secondIndex].imagePath,
                  label: '${serviceData![secondIndex].service}',
                ),
              if (secondIndex >=
                  serviceData!.length) // Handle the last card in odd cases
                const Flexible(
                  child:
                      SizedBox(), // Placeholder to fill space when there's no second card
                ),
            ],
          ),
        );
      }),
    );
  }
}

class VendorServicesCategoryCard extends StatelessWidget {
  const VendorServicesCategoryCard(
      {super.key, required this.label, this.svgIcons, this.onTap});
  final String label;
  final String? svgIcons;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 80,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFFEFEBFF),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 112,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0, left: 18.0),
                  child: Text(
                    label,
                    style: GlobalStyles.pSize12.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const Expanded(
                child: SizedBox(),
              ),
               SafeSvgNetwork(
                height: 40,
                width: 40,
                url: svgIcons!.toString(), errorWidget: Icon(Icons.error),)
            ],
          ),
        ),
      ),
    );
  }
}

class VendorListingCard extends StatelessWidget {
  const VendorListingCard(
      {super.key,
      this.businessName,
      this.address,
      this.image,
      this.totalReview = 0,
      this.bookingCount = 0,
      this.onTap,
      this.usePlain = false});
  final Function()? onTap;
  final bool usePlain;
  final String? businessName;
  final String? address;
  final String? image;
  final num? totalReview;
  final num? bookingCount;
  @override
  Widget build(BuildContext context) {
    print('image $image');
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 322,
        width: 309,
        decoration: BoxDecoration(
            color: usePlain ? Colors.white : GlobalStyles.lightPrimaryColor,
            borderRadius: BorderRadius.circular(16.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 202,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16),
                ),
               
              ),
              child:CachedNetworkImage(
                              imageUrl:
                                  '$image',
                              placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) =>
                                  const Center(child: Icon(Icons.error)),
                              fit: BoxFit.cover,
                            ),
            ),
            const SizedBox(
              height: 21,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 17.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 32,
                    padding: const EdgeInsets.only(
                        top: 4.0, bottom: 0.0, right: 8.0, left: 4.0),
                    decoration: !usePlain
                        ? BoxDecoration(
                            gradient: GlobalStyles.primaryLinearGradientColor,
                            borderRadius: BorderRadius.circular(6.0),
                          )
                        : BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                    child: Text(
                      businessName ?? 'Desire Spa and massage',
                      overflow: TextOverflow.ellipsis,
                      style: GlobalStyles.pSize18.copyWith(
                        fontWeight:
                            usePlain ? FontWeight.w500 : FontWeight.w700,
                        color: usePlain ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  Row(
                    children: [
                      Text(
                        '$totalReview',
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
                        ('($bookingCount)'),
                        style: GlobalStyles.pSize16,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  SizedBox(
                    width: 230,
                    child: Text(
                      address.toString(),
                      overflow: TextOverflow.ellipsis,
                      style: GlobalStyles.pSize16.copyWith(
                        color: const Color(0xFF555555),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BreadCumbButton extends StatelessWidget {
  const BreadCumbButton(
      {super.key,
      required this.label,
      this.isSelected = false,
      required this.onTap});
  final String label;
  final bool isSelected;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        width: 145,
        padding: const EdgeInsets.only(top: 8, bottom: 8, right: 12, left: 16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? GlobalStyles.primaryLinearGradientColor
              : GlobalStyles.defaultBreadCrumbgradient,
          borderRadius: BorderRadius.circular(32.0),
        ),
        child: Center(
          child: Text(
            label,
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w700,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class VendorListingWithService extends StatelessWidget {
  const VendorListingWithService(
      {super.key,
      this.businessName,
      this.address,
      this.image,
      this.totalReview = 0,
      this.bookingCount = 0,
      this.onTap,
      required this.service,
      this.usePlain = false});
  final Function()? onTap;
  final bool usePlain;
  final String? businessName;
  final String? address;
  final String? image;
  final num? totalReview;
  final num? bookingCount;
  final List<SearchResultServices> service;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 430,
        width: 309,
        decoration: BoxDecoration(
            color: usePlain ? Colors.white : GlobalStyles.lightPrimaryColor,
            borderRadius: BorderRadius.circular(16.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 202,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16),
                ),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: CachedNetworkImageProvider(
                    '$image',
                  ),
                ),
              ),
              child: CachedNetworkImage(
                imageUrl: '$image',
                placeholder: (context, url) =>
                    const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(
              height: 21,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 17.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 32,
                    width: 220,
                    padding: const EdgeInsets.only(
                        top: 4.0, bottom: 0.0, right: 8.0, left: 4.0),
                    decoration: !usePlain
                        ? BoxDecoration(
                            gradient: GlobalStyles.primaryLinearGradientColor,
                            borderRadius: BorderRadius.circular(6.0),
                          )
                        : BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                    child: SizedBox(
                      width: 220,
                      child: Text(
                        businessName ?? 'Desire Spa and massage',
                        overflow: TextOverflow.ellipsis,
                        style: GlobalStyles.pSize18.copyWith(
                          fontWeight:
                              usePlain ? FontWeight.w500 : FontWeight.w700,
                          color: usePlain ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  Row(
                    children: [
                      Text(
                        '$totalReview',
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
                        ('($bookingCount)'),
                        style: GlobalStyles.pSize16,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  SizedBox(
                    width: 230,
                    child: Text(
                      address.toString(),
                      overflow: TextOverflow.ellipsis,
                      style: GlobalStyles.pSize16.copyWith(
                        color: const Color(0xFF555555),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              // height: 191,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: service.length,
                  itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                      child: ServiceListingCard(
                        name: service[i].name,
                        price: service[i].price.toString(),
                        duration: service[i].duration.toString(),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
