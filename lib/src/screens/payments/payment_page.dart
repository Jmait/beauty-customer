// Import for Android features.
import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/core/apis/payment/payment_api.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/src/screens/services/booking_success.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:flutter/material.dart';

class CheckoutPaymentPage extends StatefulWidget {
  const CheckoutPaymentPage({super.key, this.data});
  final Map<String?, dynamic>? data;

  @override
  State<CheckoutPaymentPage> createState() => _CheckoutPaymentPageState();
}

class _CheckoutPaymentPageState extends State<CheckoutPaymentPage> {
  late WebViewController controller;
  // late PaymentApi paymentApi;
  bool isLoading = true;
  @override
  void initState() {
    final String? initialurl = widget.data!['url'] as String?;
    final String? reference = widget.data!['reference'] as String?;
    final String? bookedDate = widget.data!['bookedDate'] as String?;
    final String? serviceProviderId =
        widget.data!['serviceProviderId'] as String?;
    final String? providerName = widget.data!['providerName'] as String?;
    // final S
    // ChatPageNavigationData
    controller = WebViewController()
      ..loadRequest(Uri.parse('$initialurl'))
      ..setNavigationDelegate(NavigationDelegate(
        onProgress: (int progress) {
          debugPrint('WebView is loading (progress : $progress%)');
        },
        onPageStarted: (String url) {
          if (url != initialurl) {
            PaymentApi.verifyPayment('$reference');
            if (context.mounted) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingSuccessPage(
                    payload: BookingSuccessPageNavDate(
                      date: bookedDate,
                      providerName: providerName,
                      serviceProviderId: serviceProviderId,
                    ),
                  ),
                ),
                (Route<dynamic> route) => route.isFirst,
              );
            }

            // Navigator.popAndPushNamed(
            //   context,
            //   RouteNames.serviceBookingSuccessPage,
            //   arguments:
            // );

            //  paymentApi.verifyPayment('$reference');
          } else {}
          debugPrint('Page started loading: $url');
        },
        onPageFinished: (String url) {
          setState(() {
            isLoading = false;
          });
        },
      ))
      ..setJavaScriptMode(JavaScriptMode.unrestricted);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: isLoading
            ? Center(
                child: CircularProgressIndicator(),
              )
            : WebViewWidget(
                controller: controller,
              ),
      ),
    );
  }
}
