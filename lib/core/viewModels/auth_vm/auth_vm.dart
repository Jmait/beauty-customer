import 'package:beauty_connect_customer/core/apis/auth/auth_api.dart';
import 'package:beauty_connect_customer/core/apis/auth/auth_api_absract.dart';
import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/network/storage.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';

class AuthViewModel extends BaseModel implements AuthApiAbsctract {
  final AuthApis _apis = AuthApis();
  @override
  Future emailExist() {
    // TODO: implement emailExist
    throw UnimplementedError();
  }

  @override
  Future<ApiResponse> login(LoginRequestBody body) async {
    try {
      setBusy(true);
      Response response = await _apis.login(body);
      await WriteToStorage.write(
          'accessToken', response.data['data']['accessToken']);
      return ApiResponse(message: response.data['message'], statusCode: 0);
    } catch (e) {
      setBusy(false);
      return ApiResponse(message: e.toString(), statusCode: 1);

      // return e as dynamic;
    }
  }

  @override
  Future signup(SignupRequestBody bogy) {
    // TODO: implement signup
    throw UnimplementedError();
  }

  @override
  Future userActivities() {
    // TODO: implement userActivities
    throw UnimplementedError();
  }

  @override
  Future profile() async {
    print('i called');
    try {
      Response response = await _apis.profile();
      print(response);
    } catch (e) {
      print(e);
    }
  }

  @override
  Future deleteProfile() {
    // TODO: implement deleteProfile
    throw UnimplementedError();
  }
}
