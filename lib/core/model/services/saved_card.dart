class SavedCardModel {
  int? statusCode;
  String? message;
  Data? data;

  SavedCardModel({this.statusCode, this.message, this.data});

  SavedCardModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<SavedCards>? list;
  int? page;
  int? limit;
  int? total;
  int? noOfPages;
  String? nextPage;

  Data(
      {this.list,
      this.page,
      this.limit,
      this.total,
      this.noOfPages,
      this.nextPage});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <SavedCards>[];
      json['list'].forEach((v) {
        list!.add(new SavedCards.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    total = json['total'];
    noOfPages = json['noOfPages'];
    nextPage = json['nextPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['total'] = this.total;
    data['noOfPages'] = this.noOfPages;
    data['nextPage'] = this.nextPage;
    return data;
  }
}

class SavedCards {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? accountName;
  String? authCode;
  String? last4;
  String? type;
  User? user;

  SavedCards(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.accountName,
      this.authCode,
      this.last4,
      this.type,
      this.user});

  SavedCards.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    accountName = json['accountName'];
    authCode = json['authCode'];
    last4 = json['last4'];
    type = json['type'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['accountName'] = this.accountName;
    data['authCode'] = this.authCode;
    data['last4'] = this.last4;
    data['type'] = this.type;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? firstName;
  String? lastName;
  String? email;
  String? password;
  String? phoneNumber;
  String? type;
  bool? verified;
  String? status;
  String? deviceId;
  String? image;

  User(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.firstName,
      this.lastName,
      this.email,
      this.password,
      this.phoneNumber,
      this.type,
      this.verified,
      this.status,
      this.deviceId,
      this.image});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    password = json['password'];
    phoneNumber = json['phoneNumber'];
    type = json['type'];
    verified = json['verified'];
    status = json['status'];
    deviceId = json['deviceId'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phoneNumber'] = this.phoneNumber;
    data['type'] = this.type;
    data['verified'] = this.verified;
    data['status'] = this.status;
    data['deviceId'] = this.deviceId;
    data['image'] = this.image;
    return data;
  }
}
