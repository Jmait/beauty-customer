class OutGoingMessageBody {
  String? senderId;
  String? receiverId;
  String? message;
  String? messageType;
  OutGoingMessageBody({
    this.receiverId,
    this.senderId,
    this.messageType,
    this.message,
  });

  Map<String, dynamic> toJson() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'messageType': messageType,
      'message': message
    };
  }
}

class ChatPageNavigationData {
  String? receiverName;
  String? receiverId;
  String? senderId;
  ChatPageNavigationData({
    this.receiverId,
    this.receiverName,
    this.senderId,
  });
}

class BookingSuccessPageNavDate {
  String? date;
  String? providerName;
  String? serviceProviderId;
  BookingSuccessPageNavDate({
    this.date,
    this.providerName,
    this.serviceProviderId,
  });
}

class MessagesExchangeModel {
  int? statusCode;
  String? message;
  Data? data;

  MessagesExchangeModel({this.statusCode, this.message, this.data});

  MessagesExchangeModel.fromJson(Map<String, dynamic> json) {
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
  List<ChatData>? list;

  Data({this.list});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ChatData>[];
      json['list'].forEach((v) {
        list!.add(new ChatData.fromJson(v));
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

class ChatData {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? message;
  bool? readReceipt;
  String? messageType;
  List<String>? attachment;
  Sender? sender;

  ChatData(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.message,
      this.readReceipt,
      this.messageType,
      this.attachment,
      this.sender});

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    message = json['message'];
    readReceipt = json['readReceipt'];
    messageType = json['messageType'];
    attachment = json['attachment'].cast<String>();
    sender =
        json['sender'] != null ? new Sender.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['message'] = this.message;
    data['readReceipt'] = this.readReceipt;
    data['messageType'] = this.messageType;
    data['attachment'] = this.attachment;
    if (this.sender != null) {
      data['sender'] = this.sender!.toJson();
    }
    return data;
  }
}

class Sender {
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

  Sender(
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

  Sender.fromJson(Map<String, dynamic> json) {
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
