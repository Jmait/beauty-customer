import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:dio/dio.dart';

class ChatAPi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getChats(int page, int limit) async {
    Response response = await _networkProvider.call(
      '/chats?userId=$globalUserId&page=$page&limit=$limit',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getMessages(String user2Id) async {
    Response response = await _networkProvider.call(
      '/chat/messages?page=1&limit=100&userId=$user2Id&businessId=$user2Id',
      RequestMethod.get,
      true,
    );
    return response;
  }
}
