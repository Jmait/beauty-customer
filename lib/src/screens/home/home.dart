import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/services/categories.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/get_vendors_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
                  ///will be replaced with actual user picture
                  BaseViewModel<AuthViewModel>(onModelReady: (model) {
                    model.profile();
                  }, builder: (context, model, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: AlignmentDirectional.topEnd,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RouteNames.myProfile);
                            },
                            child: model.profileImage != null
                                ? ProfileImage(
                                    imageUrl: model.profileImage,
                                  )
                                : SvgPicture.asset(
                                    SvgIcons.profileCircle,
                                  ),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          'Hello ${model.firstName ?? ''}',
                          style: GlobalStyles.h25.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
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
                      onModelReady: (model) => model.getSponsoredBusiness(),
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

class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key, this.imageUrl});
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            fit: BoxFit.cover,
            image: CachedNetworkImageProvider(globalImageUrl.toString()),
          ),
        ),
        child: CachedNetworkImage(
          imageUrl: imageUrl.toString(),
          errorWidget: (context, url, error) => Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 24.0),
              child: SvgPicture.asset(
                SvgIcons.profileCircle,
              ),
            ),
          ),
        ),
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
                print(serviceData![firstIndex].id);
                Navigator.pushNamed(
                  context,
                  RouteNames.searchResult,
                );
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
                  );
                },
                svgIcons: serviceData![secondIndex].imagePath,
                label: '${serviceData![secondIndex].service}',
              ),
          ],
        ),
      );
    }));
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
    return Expanded(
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
                    style: GlobalStyles.pSize16.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const Expanded(
                child: SizedBox(),
              ),
              SvgPicture.network(
                '$svgIcons',
                width: 40,
                height: 40,
              )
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
                  // const SizedBox(
                  // height: 40,
                  // ),
                ],
              ),
            ),
            Expanded(
              // height: 191,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, i) {
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: ServiceListingCard(
                        name: 'Massage',
                        price: "100",
                        duration: "40",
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
