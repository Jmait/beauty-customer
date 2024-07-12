import 'package:beauty_connect_customer/core/model/auth/auth_model.dart';

abstract class AuthApiAbsctract {
  Future signup(SignupRequestBody bogy);
  Future login(LoginRequestBody body);
  Future emailExist();
  Future userActivities();
  Future profile();
  Future deleteProfile();
}
