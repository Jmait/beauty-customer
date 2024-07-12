import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/get_vendors_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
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
                builder: (context, model, child) {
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
                            child: SvgPicture.asset(
                              SvgIcons.profileCircle,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          'Hello',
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
                            model.setCrumbType = CrumbType.cY.name;
                          },
                          isSelected: model.crumbType == CrumbType.cY.name,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        BreadCumbButton(
                          label: 'Highest rated',
                          onTap: () {
                            model.setCrumbType = CrumbType.hV.name;
                          },
                          isSelected: model.crumbType == CrumbType.hV.name,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        BreadCumbButton(
                          label: 'Most visited',
                          onTap: () {
                            model.setCrumbType = CrumbType.mV.name;
                          },
                          isSelected: model.crumbType == CrumbType.mV.name,
                        ),
                      ],
                    ),
                  ),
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
                      itemCount: 3,
                      itemBuilder: (context, i) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 22.0),
                          child: VendorListingCard(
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
                  const SizedBox(
                    height: 56,
                  ),
                  Text(
                    'Closest to you',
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
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      itemBuilder: (context, i) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 22.0),
                          child: VendorListingCard(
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
                        return const CategoriesListing();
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

class CategoriesListing extends StatelessWidget {
  const CategoriesListing({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              VendorServicesCategoryCard(
                label: 'Spa and Aesthetic services',
              ),
              SizedBox(
                width: 10,
              ),
              VendorServicesCategoryCard(
                label: 'Makeup',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              VendorServicesCategoryCard(
                label: 'Hair Brading and styling',
              ),
              SizedBox(
                width: 10,
              ),
              VendorServicesCategoryCard(
                label: 'Piercing',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              VendorServicesCategoryCard(
                label: 'Lash Extensions',
              ),
              SizedBox(
                width: 10,
              ),
              VendorServicesCategoryCard(
                label: 'Teeth Whitening',
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Row(
            children: [
              VendorServicesCategoryCard(
                label: 'Tattoo and Piercing',
              ),
              SizedBox(
                width: 10,
              ),
              VendorServicesCategoryCard(
                label: 'Manicure and Pedicure',
              ),
            ],
          ),
        ),
      ],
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
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 80,
          width: 189,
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
              SvgPicture.asset(svgIcons ?? SvgIcons.massage)
            ],
          ),
        ),
      ),
    );
  }
}

class VendorListingCard extends StatelessWidget {
  const VendorListingCard({super.key, this.onTap, this.usePlain = false});
  final Function()? onTap;
  final bool usePlain;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 322,
        width: 322,
        decoration: BoxDecoration(
            color: usePlain ? Colors.white : GlobalStyles.lightPrimaryColor,
            borderRadius: BorderRadius.circular(16.0)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 202,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16),
                ),
                image: DecorationImage(
                  fit: BoxFit.fitHeight,
                  image: AssetImage(
                    'assets/images/announcement.png',
                  ),
                ),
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
                        top: 4.0, bottom: 8.0, right: 8.0, left: 4.0),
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
                        'Desire Spa and massage',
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
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  SizedBox(
                    width: 230,
                    child: Text(
                      '5 Ibrahim street, Osapa London',
                      overflow: TextOverflow.ellipsis,
                      style: GlobalStyles.pSize16.copyWith(
                        color: Color(0xFF555555),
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
        height: 50,
        width: 145,
        padding:
            const EdgeInsets.only(top: 12, bottom: 16, right: 12, left: 16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? GlobalStyles.primaryLinearGradientColor
              : GlobalStyles.defaultBreadCrumbgradient,
          borderRadius: BorderRadius.circular(32.0),
        ),
        child: Center(
          child: SizedBox(
            height: 21,
            child: Text(
              label,
              style: GlobalStyles.pSize16.copyWith(
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
