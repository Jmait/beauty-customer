import 'dart:async';

import 'package:beauty_connect_customer/core/apis/payment/payment_api.dart';
import 'package:beauty_connect_customer/core/apis/review/review_api.dart';
import 'package:beauty_connect_customer/core/apis/services/services_api.dart';
import 'package:beauty_connect_customer/core/apis/services/services_api_absract.dart';
import 'package:beauty_connect_customer/core/model/review/review_model.dart';
import 'package:beauty_connect_customer/core/model/services/business_details.dart';
import 'package:beauty_connect_customer/core/model/services/business_list.dart';
import 'package:beauty_connect_customer/core/model/services/categories.dart';
import 'package:beauty_connect_customer/core/model/services/saved_card.dart';
import 'package:beauty_connect_customer/core/model/services/search_result.dart';
import 'package:beauty_connect_customer/core/model/services/timeSlot.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceApiVm extends BaseModel implements ServicesAPiAbstract {
  final ServicesApi _api = ServicesApi();
  List<ServiceCategoryApiData>? _serviceCategoryData = [];
  List<Businesses>? _businessListing = [];
  List<SearchData>? _searchSata = [];
  List<Businesses>? _sponsoredBusiness = [];
  List<String>? _availableTime = [];
  List<String>? get availableTime => _availableTime;
  List<Businesses>? get sponsored => _sponsoredBusiness;
  List<Businesses>? get businessListing => _businessListing;
  List<SearchData>? get searchResult => _searchSata;
  List<ServiceCategoryApiData>? get serviceCategoryData => _serviceCategoryData;
  String? serviceCategoryTitle;
  String? serviceCategoryImage;
  @override
  Future getServiceByBusiness() {
    // TODO: implement getServiceByBusiness
    throw UnimplementedError();
  }

  Future getSelectedServiceTimeSlot(
      String? currentDate, String? serviceId) async {
    try {
      setBusy(true);
      Response response = await _api.getSelectedServiceTimeSlot(
        currentDate: '${currentDate}Z',
        serviceId: serviceId,
      );
      print(response);
      TimeSlotModel model = TimeSlotModel.fromJson(response.data);
      _availableTime = model.data;
      setBusy(false);
    } catch (e) {
      print(e);
      _availableTime = [];
      setBusy(false);
    }
  }

  int _selectedtimeIndex = 0;
  int _selectedCardIndex = 0;
  int get selectedCardIndex => _selectedCardIndex;
  int get selectedSlotIndex => _selectedtimeIndex;
  void setSlotIndex(int cardIndex, int timeIndex) {
    _selectedtimeIndex = timeIndex;
    _selectedCardIndex = selectedCardIndex;
    notifyListeners();
  }

  void newDateSelected() {
    _availableTime = [];
    notifyListeners();
  }

  @override
  Future getServiceByCategory(String categoryId) {
    // TODO: implement getServiceByCategory
    throw UnimplementedError();
  }

  @override
  Future getServiceCategories() async {
    try {
      setBusy(true);
      Response response = await _api.getServiceCategories();
      ServiceCategoriesModel model =
          ServiceCategoriesModel.fromJson(response.data);
      _serviceCategoryData = model.data;
      setBusy(false);
      return response;
    } catch (e) {
      debugPrint('$e');
    }
  }

  Future searchBusiness(SearchParams params) async {
    try {
      setBusy(true);
      Response response = await _api.searchBusiness(params);
      SearchResultModel model = SearchResultModel.fromJson(response.data);
      _searchSata = model.data!.list;

      setBusy(false);

      return response;
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }

  Future getSponsoredBusiness() async {
    try {
      setBusy(true);
      Response response = await _api.getAllBusiness(null, true, []);
      BusinessListingModel model = BusinessListingModel.fromJson(response.data);
      setBusy(false);
      _sponsoredBusiness =  model.data!.list
    !.where((e) =>e.imagePath!=null&& e.imagePath!.isNotEmpty && e.imagePath!.first != null)
    .toList();
      return response;
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }

  @override
  Future getVendorServiceDetails(String categoryId) {
    // TODO: implement getVendorServiceDetails
    throw UnimplementedError();
  }

  @override
  Future getAllBusiness(Map<String, bool>? param, bool sponsored,
      List<String?> similarStores) async {
    try {
      setBusy(true);
      Response response =
          await _api.getAllBusiness(param, sponsored, similarStores);
         
      setBusy(false);
      BusinessListingModel model = BusinessListingModel.fromJson(response.data);
     _businessListing = model.data!.list
    !.where((e) =>e.imagePath!=null&& e.imagePath!.isNotEmpty && e.imagePath!.first != null)
    .toList();
      // print(response.data);
      return response;
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }

  Future<ApiResponse> submitComplaint(ReviewBodyJson body) async {
    try {
      setBusy(true);
      await _api.writeReview(body);
      setBusy(false);
      return ApiResponse(
        message: 'Your feedback has been posted',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      print(e);
      return ApiResponse(
        message: 'Something went wrong',
        statusCode: 0,
        isSuccess: true,
      );
    }
  }

  Future<ApiResponse> writeReview(ReviewBodyJson body) async {
    try {
      setBusy(true);
      await _api.writeReview(body);
      print('here');
      print(body.toJson());
      setBusy(false);
      return ApiResponse(
        message: 'Your feedback has been posted',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      print('c is $e');
      return ApiResponse(
        message: e.toString(),
        statusCode: 0,
        isSuccess: false,
      );
    }
  }
}

class BusinessDetailsVm extends BaseModel {
  final ServicesApi _api = ServicesApi();
  List<ServiceCategory>? _serviceCategory = [];
  List<ServicesOrderJson> _serviceSelected = [];
  List get serviceSelected => _serviceSelected;
  String? _businessName;
  String? _businessAddress;
  String? _openingRange;
  String? get businessName => _businessName;
  String? get businessAddress => _businessAddress;
  String? get openingRange => _openingRange;
  num? _totalReviews;
  num? _totalBookings;
  num? get totalReviews => _totalReviews;
  num? get totalBookings => _totalBookings;
  String? _closingTime;
  String? _openingTime;
  String? get closingTime => _closingTime;
  String? get openingTime => _openingTime;
  BusinessDetailsModel? _businessDetails;
  BusinessDetailsModel? get businessDetails => _businessDetails;
  // List<Availability>? _availability = [];
  // List<Availability>? get availability => _availability;
  List<ServiceCategory>? get serviceCategory => _serviceCategory;

  Future<bool> getBusinessDirection(num lat, num lng) async {
    Uri googleMapsUrl =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(googleMapsUrl)) {
      launchUrl(googleMapsUrl);
      return true;
    }
    return false;
  }

  Future getBusinessDetails(String? businessId) async {
    try {
      print('a call reach me');
      setBusy(true);
      Response response = await _api.getBusinessDetails(businessId);
      BusinessDetailsModel model = BusinessDetailsModel.fromJson(response.data);
      _businessDetails = model;
      _businessAddress = model.data?.address1;
      _businessName = model.data?.name;
      _serviceCategory = model.data!.serviceCategory;
      _totalReviews = model.data?.totalReview;
      _totalBookings = model.data?.bookingCount;
      // _availability = model.data?.availability;
      _openingTime = model.data?.availability?[0].openingTime;
      print(model.data?.availability?[0].closingTime);
      _closingTime = model.data?.availability?[0].closingTime;
      setBusy(false);
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }
}

class BusinessServiceByCategoryVm extends BaseModel {
  final ServicesApi _api = ServicesApi();
  List<Service>? _services = [];
  List<Service>? get service => _services;
  List<ServicesOrderJson> _serviceSelected = [];
  List<ServicesOrderJson> get serviceSelected => _serviceSelected;

  addToCart(ServicesOrderJson v) {
    _serviceSelected.add(v);
    notifyListeners();
  }

  emptyCart() {
    _serviceSelected = [];
    // notifyListeners();
  }

  removeFromCart(ServicesOrderJson v) {
    _serviceSelected.remove(v);
    notifyListeners();
  }

  Future getBusinessServicesByCategory(
      String? businessId, String? serviceCategoryId) async {
    print('Api called');
    try {
      setBusy(true);
      Response response = await _api.getBusinessServiceByCategory(
          businessId, serviceCategoryId);
      ServicesListModel model = ServicesListModel.fromJson(response.data);
      _services = model.data!.list;
      setBusy(false);
    } catch (e) {
      print(e);
      setBusy(false);
    }
  }
}

class SimilarBusinessVm extends BaseModel {
  final ServicesApi _api = ServicesApi();
  List<Businesses>? _businessListing = [];
  List<Businesses>? get businessListing => _businessListing;
  Future getAllBusiness(Map<String, bool>? param, bool sponsored,
      List<String?> similarStores) async {
    try {
      setBusy(true);
      Response response =
          await _api.getAllBusiness(param, sponsored, similarStores);
      setBusy(false);
      BusinessListingModel model = BusinessListingModel.fromJson(response.data);
      _businessListing = _businessListing = model.data!.list!
    .where((e) => e.imagePath!.isNotEmpty && e.imagePath!.first != null)
    .toList();
;

      return response;
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }
}

class ReviewVm extends BaseModel {
  final ReviewApi _api = ReviewApi();
  List<ReviewList>? _reviews = [];
  List<ReviewList>? get reviews => _reviews;
  int _emojiIndex = -1;
  int get emojiIndex => _emojiIndex;
  String selectedFeedbackTypeDisplay = 'REPORT BUG';
  String selectedFeedbackTypeValue = 'REPORT_BUG';

  final Map<String, String> _feedbackTypes = {
    'REPORT BUG': 'REPORT_BUG',
    'COMPLAINT': 'COMPLAINT',
    'IMPROVEMENT': 'IMPROVEMENT',
  };
  setSelectedFeedbackTypeDisplay(String newDisplayText) {
    selectedFeedbackTypeDisplay = newDisplayText;
    selectedFeedbackTypeValue = _feedbackTypes[newDisplayText]!;
    notifyListeners();
  }

  Map<String, String> get feedbackTypes => _feedbackTypes;

  void selectedEmoji(int v) {
    _emojiIndex = v;
    notifyListeners();
  }

  Future<ApiResponse> getMyReviews(String id) async {
    try {
      setBusy(true);
      Response? response = await _api.getMyReviews(id);
      ReviewModel model = ReviewModel.fromJson(response?.data);
      _reviews = model.data?.list;
      print(response);

      setBusy(false);
      return ApiResponse(
        message: 'Reviews available',
        data: _reviews,
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        data: _reviews,
        statusCode: 1,
        isSuccess: false,
      );
    }
  }

  Future<ApiResponse> sendFeedBack(
      String? type, int rate, String? message) async {
    try {
      setBusy(true);
      await _api.sendFeedback(type, rate, message);
      setBusy(false);
      return ApiResponse(
        message: 'We have received your feedback',
        isSuccess: true,
        statusCode: 0,
      );
    } catch (e) {
      setBusy(false);
      return ApiResponse(
          message: e.toString(), isSuccess: false, statusCode: 1);
    }
  }

  Future<ApiResponse> getBusinessReviews(String id) async {
    try {
      print(id);
      setBusy(true);
      Response? response = await _api.getBusinessReviews(id);
      ReviewModel model = ReviewModel.fromJson(response?.data);
      _reviews = model.data?.list;
      print(response);

      setBusy(false);
      return ApiResponse(
        message: 'Reviews available',
        data: _reviews,
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      print(e);
      setBusy(false);
      return ApiResponse(
        message: e.toString(),
        data: _reviews,
        statusCode: 1,
        isSuccess: false,
      );
    }
  }
}

class PaymentApiVm extends BaseModel {
  final PaymentApi _api = PaymentApi();
  bool _saveCard = false;
  bool get saveCard => _saveCard;
  List<SavedCards>? _savedCardModel = [];
  List<SavedCards>? get savedCardModel => _savedCardModel;
  void setCardStatus(bool v) {
    _saveCard = v;
    notifyListeners();
  }

  Future<ApiResponse> initializePayment(
      List<BookingRequestBody>? bookings, bool saveTransactionCard) async {
    try {
      setBusy(true);
      Response response = await _api.paymentInit(bookings, saveTransactionCard);
      setBusy(false);
      return ApiResponse(
          message: response.data['data']['authorization_url'],
          data: {
            'url': response.data['data']['authorization_url'],
            'reference': response.data['data']['reference']
          },
          statusCode: 0);
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: e.toString(), statusCode: 1);
    }
  }

  Future deleteCard(String? cardId) async {
    setBusy(true);
    try {
      Response response = await _api.deleteCard(cardId);
      if (response.data != null) {
        _savedCardModel?.removeWhere((element) => element.id == cardId);
        setBusy(false);
      }
      return ApiResponse(
        message: 'Card successfully deleted',
        statusCode: 0,
        isSuccess: true,
      );
    } catch (e) {
      setBusy(false);
      debugPrint('$e');
    }
  }

  // Future verifyPayment(String reference) async {
  //   try {
  //     await _api.verifyPayment(reference);
  //   } catch (e) {
  //     setBusy(false);
  //   }
  // }

  Future getCards() async {
    try {
      setBusy(true);
      Response response = await _api.getCards();
      SavedCardModel model = SavedCardModel.fromJson(response.data);
      _savedCardModel = model.data?.list;
      setBusy(false);
    } catch (e) {
      debugPrint('$e');
      setBusy(false);
    }
  }
}
