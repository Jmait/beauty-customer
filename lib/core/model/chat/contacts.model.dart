class ChatContactCardModel {
  int? statusCode;
  String? message;
  Data? data;

  ChatContactCardModel({this.statusCode, this.message, this.data});

  ChatContactCardModel.fromJson(Map<String, dynamic> json) {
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
  List<ContactData>? list;

  Data({this.list});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ContactData>[];
      json['list'].forEach((v) {
        list!.add(new ContactData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.list != null) {
      data['list'] = this.list!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ContactData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? message;
  String? sender;
  bool? isRead;
  User? user;
  Business? business;

  ContactData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.message,
      this.sender,
      this.isRead,
      this.user,
      this.business});

  ContactData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    message = json['message'];
    sender = json['sender'];
    isRead = json['isRead'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    business = json['business'] != null
        ? new Business.fromJson(json['business'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['message'] = this.message;
    data['sender'] = this.sender;
    data['isRead'] = this.isRead;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.business != null) {
      data['business'] = this.business!.toJson();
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
    data['phoneNumber'] = this.phoneNumber;
    data['type'] = this.type;
    data['verified'] = this.verified;
    data['status'] = this.status;
    data['deviceId'] = this.deviceId;
    data['image'] = this.image;
    return data;
  }
}

class Business {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  List<String>? imagePath;
  String? websiteUrl;
  List<String>? serviceCategoryIds;
  String? address;
  Location? location;
  List<Availability>? availability;

  Business(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.name,
      this.imagePath,
      this.websiteUrl,
      this.serviceCategoryIds,
      this.address,
      this.location,
      this.availability});

  Business.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    name = json['name'];
    imagePath = json['imagePath'].cast<String>();
    websiteUrl = json['websiteUrl'];
    serviceCategoryIds = json['serviceCategoryIds'].cast<String>();
    address = json['address'];
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    if (json['availability'] != null) {
      availability = <Availability>[];
      json['availability'].forEach((v) {
        availability!.add(new Availability.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['name'] = this.name;
    data['imagePath'] = this.imagePath;
    data['websiteUrl'] = this.websiteUrl;
    data['serviceCategoryIds'] = this.serviceCategoryIds;
    data['address'] = this.address;
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    if (this.availability != null) {
      data['availability'] = this.availability!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Location {
  String? type;
  List<int>? coordinates;

  Location({this.type, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    coordinates = json['coordinates'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['coordinates'] = this.coordinates;
    return data;
  }
}

class Availability {
  String? day;
  String? startTime;
  String? endTime;

  Availability({this.day, this.startTime, this.endTime});

  Availability.fromJson(Map<String, dynamic> json) {
    day = json['day'];
    startTime = json['startTime'];
    endTime = json['endTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['day'] = this.day;
    data['startTime'] = this.startTime;
    data['endTime'] = this.endTime;
    return data;
  }
}
