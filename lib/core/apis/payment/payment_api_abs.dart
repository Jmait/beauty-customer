abstract class PaymentApiAbsctract {
  Future paymentInit(List<String> serviceIds);
  Future addCards();
  Future getCards();
  Future deleteCard();
}
