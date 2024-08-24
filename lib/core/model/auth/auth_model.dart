class SignupRequestBody {
  String? email;
  String? password;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? deviceId;
  String type = 'USER';
  SignupRequestBody({
    this.deviceId,
    this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.password,
    this.type = 'USER',
  });
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['firstName'] = firstName;
    data['phoneNumber'] = phoneNumber;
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

class CodeRequestVerification {
  String? codeToken;
  String? code;
  String? email;
  CodeRequestVerification({
    this.code,
    this.codeToken,
    this.email,
  });
}

class EditProfileBody {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? image;
  String? notificationId;
  EditProfileBody({
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.image,
    this.notificationId,
  });
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'image': image,
      'phoneNumber': phoneNumber,
      'notificationId': notificationId
    };
  }
}

class ChangePasswordBody {
  String? oldPassword;
  String? newPassword;
  ChangePasswordBody(this.newPassword, this.oldPassword);
  Map<String, dynamic> toJson() {
    return {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
    };
  }
}
