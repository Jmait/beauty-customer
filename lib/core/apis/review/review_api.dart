import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class ReviewApi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getBusinessReviews(String businessId) async {
    try {
      Response response = await _networkProvider.call(
        '/review?page=1&limit=10&businessId=$businessId',
        RequestMethod.get,
        true,
      );
      return response;
    } catch (e) {}
  }

  Future writeReview() async {}
}
