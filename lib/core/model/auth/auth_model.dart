class SignupRequestBody {
  String? email;
  String? password;
  String? firstName;
  String? lastName;
  String? deviceId;
  String type = 'USER';
  SignupRequestBody(
      {this.deviceId,
      this.email,
      this.firstName,
      this.lastName,
      this.password,
      this.type = 'USER'});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['password'] = password;
    data['email'] = email;
    data['deviceId'] = deviceId;
    data['type'] = type;
    return data;
  }
}

class LoginRequestBody {
  String? email;
  String? password;
  LoginRequestBody({this.email, this.password});
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}
