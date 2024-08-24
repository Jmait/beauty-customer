import 'package:beauty_connect_customer/core/model/services/business_details.dart';

abstract class PaymentApiAbsctract {
  Future paymentInit(
      List<BookingRequestBody>? bookings, bool saveTransactionCard);
  Future addCards();
  Future getCards();
  Future deleteCard(String? cardId);
}
