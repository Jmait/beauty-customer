import 'package:beauty_connect_customer/constants/styles.dart';
import 'package:beauty_connect_customer/constants/svg_icons.dart';
import 'package:beauty_connect_customer/core/model/services/saved_card.dart';
import 'package:beauty_connect_customer/core/network/network_error.dart';
import 'package:beauty_connect_customer/core/viewModels/provider_arch/base_view.dart';
import 'package:beauty_connect_customer/core/viewModels/services_vm/service_api_vm.dart';
import 'package:beauty_connect_customer/src/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CardsListingPage extends StatelessWidget {
  const CardsListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: MyAppBar(),
        body: BaseViewModel<PaymentApiVm>(
            onModelReady: (model) => model.getCards(),
            builder: (context, model, child) {
              if (model.isBusy) {
                return const Padding(
                  padding: EdgeInsets.only(top: 40.0),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              if (model.savedCardModel!.isEmpty) {
                return const CardListingEmptyState();
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Saved Cards',
                      style: GlobalStyles.h25,
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Text(
                      '${model.savedCardModel?.length} cards saved ',
                      style: GlobalStyles.pSize16,
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Expanded(
                      // height: MediaQuery.of(context).size.height,
                      child: ListView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: model.savedCardModel?.length,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 293,
                                height: 192,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: model.savedCardModel?[i].type
                                              .toString()
                                              .trim() !=
                                          'visa'
                                      ? const LinearGradient(
                                          colors: [
                                            Colors.pink,
                                            Colors.purple,
                                            Colors.orange
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        )
                                      : const LinearGradient(
                                          colors: [
                                            Colors.orange,
                                            Colors.purple,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                  border: Border.all(
                                    color: const Color(0xFFABABAB),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          model.savedCardModel?[i].type
                                                      .toString()
                                                      .trim() ==
                                                  'visa'
                                              ? SvgIcons.visaBrand
                                              : SvgIcons.mastercardBrand,
                                        ),
                                        const Expanded(child: SizedBox()),
                                        InkWell(
                                          onTap: () {
                                            print(model.savedCardModel?[i].type
                                                    .toString()
                                                    .trim() ==
                                                'visa');
                                            showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return Dialog(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                    ),
                                                    child: CustomAlertDialog(
                                                      acceptText: 'Delete card',
                                                      title:
                                                          'Delete your card?',
                                                      onAccept: () async {
                                                        Navigator.pop(context);
                                                        final card = model
                                                            .savedCardModel?[i];
                                                        ApiResponse response =
                                                            await model
                                                                .deleteCard(
                                                          card?.id,
                                                        );
                                                        if (response.isSuccess ==
                                                                true &&
                                                            context.mounted) {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        } else {
                                                          Navigator.pop(
                                                            context,
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  );
                                                });
                                          },
                                          child: SvgPicture.asset(
                                            SvgIcons.trashWhite,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 48,
                                    ),
                                    Text(
                                      'Card Number',
                                      style: GlobalStyles.pSize16.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8.0,
                                    ),
                                    Text(
                                      '****   ****   ****   ${model.savedCardModel?[i].last4}',
                                      style: GlobalStyles.pSize18.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          }),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }
}

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    super.key,
    this.onAccept,
    this.acceptText,
    this.content,
    this.title,
  });
  final Function()? onAccept;
  final String? acceptText;
  final String? content;
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 283,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.only(
        top: 24,
        left: 16,
        right: 16,
      ),
      width: 371,
      child: Column(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(
                context,
              );
            },
            child: const Align(
                alignment: AlignmentDirectional.topEnd,
                child: Icon(Icons.close)),
          ),
          Text(
            title ?? 'Are you sure',
            style: GlobalStyles.h25
                .copyWith(fontWeight: FontWeight.w700, fontSize: 24),
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            content ??
                'Are you sure you want to delete this card. This action cannot be undone',
            style: GlobalStyles.pSize14,
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 22,
          ),
          SecondaryButton(
            borderColor: const Color(0xFFBF1818),
            textColor: const Color(0xFFA10909),
            onPressed: onAccept,
            label: '$acceptText',
          ),
          const SizedBox(
            height: 12,
          ),
          SecondaryButton(
              label: 'Cancel',
              onPressed: () {
                Navigator.pop(context);
              })
        ],
      ),
    );
  }
}

// class PaymentCardListing extends StatelessWidget {
//   const PaymentCardListing(
//       {super.key, required this.savedCards, this.onDelelte});

//   final List<SavedCards>? savedCards;
//   final Function()? onDelelte;
//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }

class CardListingEmptyState extends StatelessWidget {
  const CardListingEmptyState({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            SvgIcons.noCards,
            width: 224,
            height: 224,
          ),
          const SizedBox(
            height: 24,
          ),
          Text(
            'No Saved Cards Yet',
            style: GlobalStyles.pSize20.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 60.0, right: 60),
            child: Text(
              'Your cards will be stored here when you save them ',
              textAlign: TextAlign.center,
              style: GlobalStyles.pSize18,
            ),
          ),
        ],
      ),
    );
  }
}

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;

  MyAppBar({this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        '$title',
        style: TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.white,
      elevation: 0,
      // iconTheme: IconThemeData(color: Colors.white),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
