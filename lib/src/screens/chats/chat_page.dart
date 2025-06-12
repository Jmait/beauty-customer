import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, this.payload});
  final ChatPageNavigationData? payload;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          '${widget.payload?.receiverName}',
          style: GlobalStyles.h16.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: BaseViewModel<OutgoingAndIncomingMessageVm>(onModelReady: (model) {
        model.initializedSocket('${widget.payload?.senderId}');
        model.getMessages('${widget.payload?.receiverId}');
      }, builder: (context, model, child) {
        if (model.isBusy) return Center(child: CircularProgressIndicator());
        return Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16),
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: ListView.builder(
                      itemCount: model.chats?.length,
                      itemBuilder: (context, i) {
                        print(model.chats?[i].sender);
                        return Padding(
                          padding: const EdgeInsets.only(top: 40.0, bottom: 32),
                          child: MessageCard(
                            isMe: model.chats?[i].sender == globalUserId,
                            message: '${model.chats?[i].message}',
                          ),
                        );
                      }),
                ),
              ),
              Stack(
                alignment: AlignmentDirectional.bottomStart,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: GlobalStyles.primaryLightGreyColor,
                      borderRadius: BorderRadius.all(
                        Radius.circular(8.0),
                      ),
                    ),
                    constraints: const BoxConstraints(
                      maxWidth: 395,
                    ),
                    child: TextFormField(
                      minLines: 1,
                      maxLines: 5,
                      controller: _controller,
                      style: GlobalStyles.pSize14.copyWith(
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        hintStyle: GlobalStyles.pSize14,
                        hintText: 'Send message...',
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () {
                        OutGoingMessageBody body = OutGoingMessageBody(
                          receiverId: widget.payload?.receiverId,
                          senderId: widget.payload?.senderId,
                          messageType: 'TEXT',
                          message: _controller.text,
                        );
                        model.sendMessage(body);
                        _controller.clear();
                        _scrollController.animateTo(
                          _scrollController.position.minScrollExtent,
                          curve: Curves.easeOut,
                          duration: const Duration(milliseconds: 100),
                        );
                      },
                      child: Align(
                        alignment: AlignmentDirectional.bottomEnd,
                        child: Transform.rotate(
                          angle: 175,
                          child: const Icon(Icons.send),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    ));
  }
}

class MessageCard extends StatelessWidget {
  const MessageCard({super.key, this.isMe = true, required this.message});
  final bool isMe;
  final String message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.topRight : Alignment.topLeft,
      child: Container(
        padding:
            const EdgeInsets.only(top: 5.0, bottom: 5.0, right: 8.0, left: 8.0),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFFE2E2E2),
          ),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(isMe ? 5.0 : 15.0),
              topLeft: Radius.circular(isMe ? 15.0 : 5.0),
              bottomLeft: Radius.circular(isMe ? 5.0 : 15.0),
              bottomRight: Radius.circular(isMe ? 15.0 : 5.0)),
          color: isMe ? const Color(0xFF031624) : Colors.white,
        ),
        constraints: const BoxConstraints(
          minHeight: 41,
          minWidth: 123,
          maxWidth: 254,
        ),
        child: Text(
          message,
          style: GlobalStyles.pSize14.copyWith(
            color: isMe ? Colors.white : Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
