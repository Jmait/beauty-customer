import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:beauty_connect_customer/src/widgets/reusable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ServiceBookingCheckOutPage extends StatelessWidget {
  const ServiceBookingCheckOutPage({super.key, this.data});
  final Map<String, dynamic>? data;

  @override
  Widget build(BuildContext context) {
    final serviceOrdered = data?['serviceOrdered'] as List<ServicesOrderJson>?;
    final List<BookingRequestBody>? bookingBody =
        data?['bookingBody'] as List<BookingRequestBody>?;
    final String? providerName = data?['providerName'];
    final String? providerId = data?['providerId'];
    final subTotal = serviceOrdered!.fold(
        0,
        (previousValue, element) =>
            previousValue + int.parse('${element.price ?? 0}'));
    final num bookingFee = subTotal * 0.02;
    final num totalPayment = subTotal + bookingFee;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: BaseViewModel<PaymentApiVm>(builder: (context, model, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                  child: Text(
                    'Checkout',
                    style: GlobalStyles.h25.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 31,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                  child: Column(
                    children: List.generate(
                      serviceOrdered.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: ServicesBookedCard(
                          time: bookingBody![index].date,
                          showTime: true,
                          serviceName: serviceOrdered[index].serviceName,
                          serviceId: serviceOrdered[index].serviceId,
                          price: serviceOrdered[index].price,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                const Divider(
                  thickness: 2.0,
                ),
                const SizedBox(
                  height: 40,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      bottom: 48.0, left: 16.0, right: 16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Sub total (${serviceOrdered.length} ${serviceOrdered.length < 2 ? 'service' : 'services'})',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'N$subTotal',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Row(
                        children: [
                          Text(
                            'Booking Fee',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'N$bookingFee',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const Divider(),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Text(
                            'Total',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            'N$totalPayment',
                            style: GlobalStyles.pSize16
                                .copyWith(fontWeight: FontWeight.w500),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(
                  thickness: 2.0,
                ),
                const SizedBox(
                  height: 40,
                ),
                Center(
                  child: Container(
                    height: 101,
                    width: 391,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBFBFB),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    padding: const EdgeInsets.only(
                        left: 24, right: 24, top: 16, bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(SvgIcons.dangerAlert),
                        const SizedBox(
                          width: 18.0,
                        ),
                        Expanded(
                          child: SizedBox(
                            width: 301,
                            child: Text(
                              'Cancel  for free up to 48 hours ahead, otherwise you will be charged 50% of the service price for late cancellation',
                              style: GlobalStyles.pSize16.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40.0,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        'Save my card details',
                        style: GlobalStyles.pSize16,
                      ),
                      const Expanded(child: SizedBox()),
                      Switch(
                        activeTrackColor: const Color(0xFF289B34),
                        inactiveThumbColor: Colors.white,
                        trackOutlineColor: MaterialStateProperty.all<Color>(
                            const Color(0xFFD9D9D9)),
                        inactiveTrackColor: const Color(0xFFD9D9D9),
                        value: model.saveCard,
                        onChanged: (v) {
                          model.setCardStatus(v);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 28,
                ),
                const Divider(
                  thickness: 2.0,
                ),
                const SizedBox(
                  height: 40,
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, right: 16.0, bottom: 40),
                  child: PrimaryButton(
                    onPressed: () async {
                      final res = await model.initializePayment(
                          bookingBody, model.saveCard);
                      if (res.statusCode == 0 && context.mounted) {
                        Navigator.pushNamed(
                          context,
                          RouteNames.checkoutPage,
                          arguments: {
                            'url': res.data!['url'],
                            'reference': res.data!['reference'],
                            'bookedDate': bookingBody?[0].date,
                            'providerName': providerName,
                            'serviceProviderId': providerId
                          },
                        );
                      }
                    },
                    label: model.isBusy ? 'Please wait...' : 'Make payment',
                  ),
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
