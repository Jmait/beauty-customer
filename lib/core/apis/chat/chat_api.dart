import 'package:beauty_connect_customer/core/network/network_request.dart';
import 'package:dio/dio.dart';

class ChatAPi {
  final NetworkProvider _networkProvider = NetworkProvider();
  Future getChats(int page, int limit) async {
    Response response = await _networkProvider.call(
      '/chats?page=$page&limit=$limit',
      RequestMethod.get,
      true,
    );
    return response;
  }

  Future getMessages(String user2Id) async {
    Response response = await _networkProvider.call(
      '/chat/$user2Id/messages?page=1&limit=10',
      RequestMethod.get,
      true,
    );
    return response;
  }
}
