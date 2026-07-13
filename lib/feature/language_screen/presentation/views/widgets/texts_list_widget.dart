import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../core/widgets/no_internet_widget.dart';
import '../../../../../generated/l10n.dart';
import '../../../../languages/data/models/language_model.dart';
import '../../../data/models/text_model.dart';
import '../../manger/texts_cubit.dart';
import 'text_widget.dart';

class TextsListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const TextsListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<TextsCubit, TextsState>(
        builder: (context, state) {
          if (state is TextsError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<TextsCubit>().getTexts(languageModel.id ?? '');
              },
            );
          }

          final isLoading = state is TextsLoading || state is TextsInitial;
          final List<TextModel> texts = (state is TextsLoaded) ? state.texts : [];
          final itemCount = isLoading ? 3 : texts.length;

          // إذا اكتمل التحميل وكانت القائمة فارغة، لا تعرض شيئاً
          if (!isLoading && texts.isEmpty) return const SizedBox();

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.text_bubble_fill,
                  title: S.of(context).texts,
                ),
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: itemCount,
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    itemBuilder: (context, index) {

                      // 👈 التصحيح هنا: استخدام index مباشرة بدون طرح 1
                      final currentText = isLoading
                          ? TextModel(
                        id: 'dummy_text_id_$index',
                        languageId: languageModel.id,
                        title: 'S.of(context).dummyTitle', // 👈 إزالة علامات التنصيص لتفعيل الترجمة
                        body: 'S.of(context).dummyBody',   // 👈 إزالة علامات التنصيص
                      )
                          : texts[index]; // 👈 التصحيح هنا

                      return SizedBox(
                        width: 150,
                        child: TextWidget(
                          textModel: currentText,
                          languageId: languageModel.id ?? '',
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