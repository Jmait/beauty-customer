import 'package:beauty_connect_customer/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class ServicesApi implements ServicesAPiAbstract {
  final NetworkProvider _networkProvider = NetworkProvider();
  @override
  Future getServiceByBusiness() {
    // TODO: implement getServiceByBusiness
    throw UnimplementedError();
  }

  @override
  Future getServiceByCategory(String categoryId) {
    // TODO: implement getServiceByCategory
    throw UnimplementedError();
  }

  @override
  Future getServiceCategories() async {
    Response response = await _networkProvider.call(
      '/service-category',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future getVendorServiceDetails(String categoryId) {
    // TODO: implement getVendorServiceDetails
    throw UnimplementedError();
  }
}
