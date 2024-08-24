import 'package:beauty_connect_customer/constants/route_names.dart';
import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/viewModels/auth_vm/auth_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat.model.dart';
import 'package:beauty_connect_customer/core/viewModels/chat_vm/chat_vm.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/src/screens/home/home.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ChatContactPage extends StatelessWidget {
  const ChatContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, RouteNames.myProfile);
                    //if user not authenticated take them to login
                  },
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: ProfileImage(
                      imageUrl: globalImageUrl,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  'Chat',
                  style: GlobalStyles.h25.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  height: 60,
                ),
                BaseViewModel<ChatViewModel>(onModelReady: (model) {
                  model.getChats();
                }, builder: (context, model, child) {
                  if (model.isBusy) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (model.contactList!.isEmpty) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 80,
                        ),
                        ChatContactsEmptyStateCard(),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height,
                        child: ListView.builder(
                            itemCount: model.contactList?.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  print(
                                      'my id is ${model.contactList?[index].user2?.id}');
                                  Navigator.pushNamed(
                                    context,
                                    RouteNames.chatPage,
                                    arguments: ChatPageNavigationData(
                                      receiverId:
                                          model.contactList?[index].user2?.id,
                                      senderId:
                                          model.contactList?[index].user1?.id,
                                      receiverName:
                                          '${model.contactList?[index].user2?.lastName} ${model.contactList?[index].user2?.firstName}',
                                    ),
                                  );
                                },
                                child: ContactsCard(
                                  image: model.contactList?[index].user2?.image,
                                  name:
                                      '${model.contactList?[index].user2?.lastName} ${model.contactList?[index].user2?.firstName}',
                                  message: model.contactList?[index].message,
                                ),
                              );
                            }),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ChatContactsEmptyStateCard extends StatelessWidget {
  const ChatContactsEmptyStateCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SvgPicture.asset(
            SvgIcons.noMessageEmoji,
          ),
        ),
        Text(
          'No Chat Yet',
          style: GlobalStyles.pSize20.copyWith(
            fontSize: 21,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(
          height: 24,
        ),
        SizedBox(
          width: 350,
          height: 48,
          child: Text(
            'When you book an appointment you will be able to chat with the provider here',
            style: GlobalStyles.pSize16.copyWith(
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 70),
        PrimaryButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteNames.searchPage);
          },
          label: 'Search Services',
        )
      ],
    );
  }
}

class ContactsCard extends StatelessWidget {
  const ContactsCard({
    super.key,
    this.message,
    this.name,
    this.image,
  });
  final String? message;
  final String? name;
  final String? image;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 48, width: 48, child: CircleAvatar()),
              SizedBox(
                width: 16,
              ),
              Text(
                '$name',
                style: GlobalStyles.pSize16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              SizedBox(
                width: 170,
                child: Text(
                  '$message',
                  overflow: TextOverflow.ellipsis,
                  style: GlobalStyles.pSize16,
                ),
              )
            ],
          ),
          const Divider(
            thickness: 0.5,
            color: Color(0xFFD5D7D5),
          ),
        ],
      ),
    );
  }
}
