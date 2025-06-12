import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/screens/activity/appointment.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/forms.dart';
import 'package:beauty_connect_customer/src/widgets/toast.dart';

import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    String? searchTerms;
    String? place;
    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16, top: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppCustomHeader(
                title: 'Search',
              ),
              const SizedBox(
                height: 32,
              ),
              PrimaryFormField(
                onChanged: (v) {
                  searchTerms = v;
                },
                prefixIcon: const Icon(
                  Icons.search,
                ),
                hintText: 'Search for service',
              ),
              const SizedBox(
                height: 16.0,
              ),
              PrimaryFormField(
                onChanged: (v) {
                  place = v;
                },
                prefixIcon: const Icon(
                  Icons.location_on_outlined,
                  size: 20.0,
                ),
                hintText: 'Where',
              ),
              const SizedBox(
                height: 16.0,
              ),
              PrimaryButton(
                onPressed: () {
                  if (searchTerms == null) {
                    SnackbarToast.showSnackbar(
                      context,
                      'Please enter search term',
                    );
                    return;
                  }
                  Navigator.pushNamed(
                    context,
                    RouteNames.searchResult,
                    arguments: SearchParams(
                      searchTerms: searchTerms,
                      place: place,
                    ),
                  );
                },
                label: 'Search Beauty Connect',
              ),
              const SizedBox(
                height: 64.0,
              ),
              Text(
                'Categories',
                style: GlobalStyles.pSize20.copyWith(
                  fontSize: 21,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              BaseViewModel<ServiceApiVm>(
                  onModelReady: (model) => model.getServiceCategories(),
                  builder: (context, model, child) {
                    if (model.isBusy) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return CategoriesListing(
                      serviceData: model.serviceCategoryData,
                    );
                  })
            ],
          ),
        ),
      ),
    ));
  }
}
