import 'package:beauty_connect_customer/core/apis/payment/payment_api_abs.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class PaymentApi implements PaymentApiAbsctract {
  final NetworkProvider _networkProvider = NetworkProvider();
  @override
  Future addCards() {
    // TODO: implement addCards
    throw UnimplementedError();
  }

  @override
  Future deleteCard(String? cardId) async {
    Response response = await _networkProvider.call(
      '/payment/card/$cardId',
      RequestMethod.delete,
      true,
    );
    return response;
  }

  @override
  Future getCards() async {
    Response response = await _networkProvider.call(
      '/payment/cards',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future paymentInit(
      List<BookingRequestBody>? bookings, bool saveTransactionCard) async {
    Response response = await _networkProvider
        .call('/payment/init', RequestMethod.post, true, data: {
      'bookings': bookings?.map((e) => e.toJson()).toList(),
      'paymentType': 'BOOKING',
      'saveTransactionCard': saveTransactionCard,
    });
    return response;
  }

  static Future verifyPayment(String reference) async {
    final NetworkProvider networkProvider = NetworkProvider();
    print('$reference called');
     try {
        Response response = await networkProvider.call(
      '/payment/verify-payment',
      RequestMethod.post,
      data: {'reference': reference},
      true,
    );
     print(response);
    return response;
     } catch (e) {
      print(e); 
     }
   
  }
}
