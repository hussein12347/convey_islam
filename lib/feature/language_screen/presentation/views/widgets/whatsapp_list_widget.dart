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

  const WhatsappListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<WhatsappCubit, WhatsappState>(
        builder: (context, state) {
          if (state is WhatsappError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<WhatsappCubit>().getWhatsapp(languageModel.id ?? '');
              },
            );
          }

          final isLoading = state is WhatsappLoading || state is WhatsappInitial;
          final List<WhatsappModel> whatsappList = (state is WhatsappLoaded) ? state.whatsapp : [];

          return Skeletonizer(
            enabled: isLoading,
            child: (whatsappList.isEmpty)?SizedBox.shrink():Column(
              children: [
                SectionHeader(

                  icon:CupertinoIcons.chat_bubble_2_fill,
                  title:S.of(context).whatsapp_contact,
                ),
                SizedBox(
                  height: 140, // ارتفاع أصغر لأن الويدجت لا تحتوي على صور كبيرة

                  child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: isLoading ? 4 : whatsappList.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  itemBuilder: (context, index) {
                    final currentWhatsapp = isLoading
                        ? WhatsappModel(
                      id: 'dummy_wa_$index',
                      name: 'جاري التحميل...',
                      number: '+201000000000',
                    )
                        : whatsappList[index];

                    return SizedBox(
                      width: 120, // عرض مناسب للبطاقة
                      child: WhatsappWidget(
                        whatsappModel: currentWhatsapp,
                      ),
                    );
                  },
                                  ),
                ),]
            ),
          );
        },
      ),
    );
  }
}