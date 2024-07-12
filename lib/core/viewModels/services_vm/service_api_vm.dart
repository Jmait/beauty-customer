import 'package:beauty_connect_customer/core/apis/services/services_api.dart';
import 'package:beauty_connect_customer/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';

class ServiceApiVm extends BaseModel implements ServicesAPiAbstract {
  final ServicesApi _api = ServicesApi();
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
    try {
      Response response = await _api.getServiceCategories();
      // print(response);
      return response;
    } catch (e) {}
  }

  @override
  Future getVendorServiceDetails(String categoryId) {
    // TODO: implement getVendorServiceDetails
    throw UnimplementedError();
  }
}
