import 'package:beauty_connect_customer/core/apis/chat/chat_api.dart';
import 'package:beauty_connect_customer/core/model/chat/contacts.model.dart';
import 'package:beauty_connect_customer/core/network/storage.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/app_state.dart';
import 'package:dio/dio.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class OutgoingAndIncomingMessageVm extends BaseModel {
  final ChatAPi _aPi = ChatAPi();
  late io.Socket socket;
  List<ChatData>? _chats = [];
  List<ChatData>? get chats => _chats;
  Future initializedSocket(String userId) async {
    Map<String, dynamic> socketOptions = {
      'transports': ['websocket'],
      'autoConnect': false,
    };
    try {
      socket = io.io(
          'https://beautyconnect-backend.onrender.com?userId=$userId',
          socketOptions);
      socket.io.options?['extraHeaders'] = {
        'Authorization': 'Bearer ${await AccessToken.getToken()}'
      };
      socket.connect();
      socket.onConnect((data) {
        print('i am connected');
        /***Perform desired action */
      });
    } catch (e) {
      // errorMessage = e.toString();
    }
  }

  Future getMessages(user2Id) async {
    try {
      setBusy(true);
      Response response = await _aPi.getMessages(user2Id);
      MessagesExchangeModel model =
          MessagesExchangeModel.fromJson(response.data);
      _chats = model.data?.list;
      setBusy(false);
    } catch (e) {
      setBusy(false);
      print(e);
    }
  }

  void sendMessage(OutGoingMessageBody body) {
    socket.emit('sendMessage', body.toJson());
    _chats?.add(
      ChatData(
        id: '',
        message: body.message,
        sender: body.senderId,
      ),
    );
    notifyListeners();
  }

   void incomingMessage() {
    print('incoming message');
    try {
      socket.on('receivedMessage', (data) {
        IncomingChat chat = IncomingChat.fromJson(data);
        _chats!.add(ChatData(
          message: chat.chat?.message,
          sender: chat.chat?.sender,
        ));
        // print(data);
        notifyListeners();
      });
    } catch (e) {}
  }

}

class ChatViewModel extends BaseModel {
  final ChatAPi _aPi = ChatAPi();
  List<ContactData>? _contactList = [];
  List<ContactData>? get contactList => _contactList;
  late io.Socket socket;
  Future initializedSocket(String userId) async {
    Map<String, dynamic> socketOptions = {
      'transports': ['websocket'],
      'autoConnect': false,
    };
    try {
      socket = io.io(
          'https://beautyconnect-backend.onrender.com?userId=$userId',
          socketOptions);
      socket.io.options?['extraHeaders'] = {
        'Authorization': 'Bearer ${await AccessToken.getToken()}'
      };
      socket.connect();
      socket.onConnect((data) {
        print('i am connected');
        /***Perform desired action */
      });
    } catch (e) {
      // errorMessage = e.toString();
    }
  }

  Future getChats() async {
    try {
      setBusy(true);
      Response response = await _aPi.getChats(1, 100);
      print(response);
      ChatContactCardModel model = ChatContactCardModel.fromJson(response.data);

      _contactList = model.data!.list;
      setBusy(false);
    } catch (e) {
      print(e);
      setBusy(false);
    }
  }
}
