import 'package:beauty_connect_customer/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class AuthApis implements AuthApiAbsctract {
  final NetworkProvider _networkProvider = NetworkProvider();
  @override
  Future emailExist() {
    // TODO: implement emailExist
    throw UnimplementedError();
  }

  @override
  Future login(LoginRequestBody body) async {
    Response response = await _networkProvider.call(
      '/user/authenticate',
      RequestMethod.post,
      false,
      data: body.toJson(),
    );
    return response;
  }

  @override
  Future signup(SignupRequestBody bogy) {
    // TODO: implement signup
    throw UnimplementedError();
  }

  @override
  Future userActivities() async {
    Response response = await _networkProvider.call(
      '/user/activities',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future profile() async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.get,
      true,
    );
    return response;
  }

  @override
  Future deleteProfile() async {
    Response response = await _networkProvider.call(
      '/user',
      RequestMethod.delete,
      true,
    );
    return response;
  }
}
