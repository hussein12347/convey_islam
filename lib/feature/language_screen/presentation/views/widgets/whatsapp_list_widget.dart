import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/whatsapp_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/models/whatsapp_model.dart';
import '../../manger/whatsapp_cubit.dart';

class WhatsappListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const WhatsappListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<WhatsappCubit, WhatsappState>(
        builder: (context, state) {
          if (state is WhatsappError) {
            return Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.chat_bubble_2_fill,
                  title: S.of(context).whatsapp_contact,
                ),
                NoInternetWidget(
                  onRetry: () {
                    context
                        .read<WhatsappCubit>()
                        .getWhatsapp(languageModel.id ?? '');
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is WhatsappLoading || state is WhatsappInitial;

          final List<WhatsappModel> whatsappList =
          state is WhatsappLoaded ? state.whatsapp : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.chat_bubble_2_fill,
                  title: S.of(context).whatsapp_contact,
                ),
                if (isLoading)
                  SizedBox(
                    height: 140,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final dummyWhatsapp = WhatsappModel(
                          id: 'dummy_wa_$index',
                          name: 'اسم تجريبي',
                          number: '+201000000000',
                        );

                        return SizedBox(
                          width: 120,
                          child: WhatsappWidget(
                            whatsappModel: dummyWhatsapp,
                          ),
                        );
                      },
                    ),
                  )
                else if (whatsappList.isEmpty)
                  SizedBox(
                    height: 120,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            CupertinoIcons.chat_bubble_2,
                            size: 64,
                          ),
                          Transform.rotate(
                            angle: -0.65,
                            child: Container(
                              width: 78,
                              height: 5,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .error
                                    .withOpacity(0.75),
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 140,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: whatsappList.length,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 120,
                          child: WhatsappWidget(
                            whatsappModel: whatsappList[index],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}