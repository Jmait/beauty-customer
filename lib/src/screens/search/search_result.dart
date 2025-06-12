import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key, required this.searchParams});
  final SearchParams searchParams;

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController termController =
        TextEditingController(text: widget.searchParams.searchTerms);
    TextEditingController placeController =
        TextEditingController(text: widget.searchParams.place);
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
            onModelReady: (m) =>
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  m.searchBusiness(widget.searchParams);
                }),
            builder: (context, model, child) {
              return Column(
                children: [
                  PrimaryFormField(
                    controller: termController,
                    keyboardType: TextInputType.text,
                    keyboardAction: TextInputAction.search,
                    onSubmitted: (v) {
                      final SearchParams params = SearchParams(
                        searchTerms: termController.text,
                        place: placeController.text,
                      );
                      model.searchBusiness(params);
                    },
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
                    keyboardType: TextInputType.text,
                    keyboardAction: TextInputAction.search,
                    onSubmitted: (v) {
                      final SearchParams params = SearchParams(
                        searchTerms: termController.text,
                        place: placeController.text,
                      );
                      model.searchBusiness(params);
                    },
                    controller: placeController,
                    prefixIcon: const Icon(
                      Icons.location_on_outlined,
                      size: 20.0,
                    ),
                    hintText: 'Where',
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  if (model.searchResult!.isEmpty && model.isBusy == false)
                    Padding(
                      padding: EdgeInsets.only(
                          top: 70.0,
                          bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(SvgIcons.searchNotFound),
                          Text(
                            'No Search Results ',
                            style: GlobalStyles.pSize20.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(
                            height: 14,
                          ),
                          Text(
                            'Sorry, We couldn’t find what you were looking for. Please try again or try a different search.',
                            style: GlobalStyles.pSize16,
                            textAlign: TextAlign.center,
                          )
                        ],
                      ),
                    ),
                  Expanded(
                    // height: MediaQuery.of(context).size.height,
                    child: ListView.builder(
                        // physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount:
                            model.isBusy ? 1 : model.searchResult!.length,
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
                              service:
                                  model.searchResult?[index].services ?? [],
                              image: model.searchResult?[index].imagePath?[0],
                              businessName: model.searchResult?[index].name,
                              bookingCount:
                                  model.searchResult?[index].bookingCount,
                              totalReview:
                                  model.searchResult?[index].totalReview,
                              address: model.searchResult?[index].address1,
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
