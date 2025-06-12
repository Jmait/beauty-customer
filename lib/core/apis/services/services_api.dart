import 'package:beauty_connect_customer/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class ServicesApi implements ServicesAPiAbstract {
  final NetworkProvider _networkProvider = NetworkProvider();
  @override
  Future getServiceByBusiness() {
    // TODO: implement getServiceByBusiness
    throw UnimplementedError();
  }

  Future getServiceForReviewOrComplain(String userId) async {
    Response response = await _networkProvider.call(
      '/appointments?page=1&limit=100&status=completed&userId=$userId',
      RequestMethod.get,
      true,
    );
    print(response);
    return response;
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

  Future cancelBooking(String bookingId) async {
    Response response = await _networkProvider.call(
      '/booking/$bookingId',
      RequestMethod.delete,
      true,
    );
    return response;
  }

  Future getBusinessServiceByCategory(
      String? businessId, String? serviceCategoryId) async {
    Response response = await _networkProvider.call(
      '/service/?businessId=$businessId&page=1&limit=10&serviceCategoryId=$serviceCategoryId',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getBusinessDetails(String? businessId) async {
    print(businessId);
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

  Future searchBusiness(SearchParams params) async {
    List<String?> categories = [params.categoryId];
    Response response = await _networkProvider.call(
      '/business?page=1&limit=100&search=${params.searchTerms}&similarByCategories=$categories',
      RequestMethod.get,
      true,
    );

    return response;
  }

  Future writeReview(ReviewBodyJson body) async {
    Response response = await _networkProvider.call(
      '/review',
      RequestMethod.post,
      data: body.toJson(),
      true,
    );

    return response;
  }
}

class ReviewBodyJson {
  String? appointmentId;
  String? type;
  String? message;
  double rate;
  ReviewBodyJson(
    this.appointmentId,
    this.type,
    this.message,
    this.rate,
  );
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['appointmentId'] = appointmentId;
    data['message'] = message;
    data['type'] = type;
    if (type == 'FEEDBACK') {
      data['rate'] = rate;
    }
    return data;
  }
}
