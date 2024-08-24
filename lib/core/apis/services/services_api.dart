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
  Future getAllBusiness(Map<String, bool>? param, bool sponsored,
      List<String?> similarStores) async {
    param ??= {
      'isClosest': false,
      'isMostVisited': false,
      'isHighRated': false
    };
    // bool? isClosest = param['isClosest'];
    bool? isMostVisited = param['isMostVisited'];
    bool? isHighRated = param['isHighRated'];
    Response response = await _networkProvider.call(
      '/business?page=1&limit=10&mostVisited=$isMostVisited&mostRated=$isHighRated&sponsored=$sponsored&latitude=0&longitude=0',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getSelectedServiceTimeSlot(
      {String? currentDate, String? serviceId}) async {
    print(currentDate);
    Response response = await _networkProvider.call(
      '/service/$serviceId/slot?date=$currentDate',
      RequestMethod.get,
      true,
    );
    return response;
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

  Future getBusinessServiceByCategory(
      String? businessId, String? serviceCategoryId) async {
    Response response = await _networkProvider.call(
      '/service/$businessId?page=1&limit=10&serviceCategoryId=$serviceCategoryId',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getBusinessDetails(String? businessId) async {
    Response response = await _networkProvider.call(
      '/business/$businessId',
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

  Future searchBusiness(String categoryId, String place) async {
    Response response = await _networkProvider.call(
      '/business?page=1&limit=10&place=$place',
      RequestMethod.get,
      true,
    );
    return response;
  }
}
