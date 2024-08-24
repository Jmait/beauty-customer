import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:flutter/material.dart';

class SearchResultPage extends StatelessWidget {
  const SearchResultPage({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16,
          // bottom: 100,
        ),
        child: BaseViewModel<ServiceApiVm>(
            onModelReady: (m) => m.searchBusiness(),
            builder: (context, model, child) {
              return Column(
                children: [
                  PrimaryFormField(
                    onChanged: (v) {},
                    prefixIcon: const Icon(
                      Icons.search,
                    ),
                    hintText: 'Search for service',
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  PrimaryFormField(
                    onChanged: (v) {},
                    prefixIcon: const Icon(
                      Icons.location_on_outlined,
                      size: 20.0,
                    ),
                    hintText: 'Where',
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  Expanded(
                    // height: MediaQuery.of(context).size.height,
                    child: ListView.builder(
                        // physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount:
                            model.isBusy ? 1 : model.businessListing!.length,
                        itemBuilder: (context, index) {
                          if (model.isBusy) {
                            return const Padding(
                              padding: EdgeInsets.only(top: 40.0),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: VendorListingWithService(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteNames.serviceDetailsPage,
                                  arguments: model.businessListing?[index].id,
                                );
                              },
                              image:
                                  model.businessListing?[index].imagePath?[0],
                              businessName: model.businessListing?[index].name,
                              bookingCount:
                                  model.businessListing?[index].bookingCount,
                              totalReview:
                                  model.businessListing?[index].totalReview,
                              address: model.businessListing?[index].address1,
                            ),
                          );
                        }),
                  )
                ],
              );
            }),
      ),
    ));
  }
}
