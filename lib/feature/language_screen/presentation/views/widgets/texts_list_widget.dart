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

  const TextsListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<TextsCubit, TextsState>(
        builder: (context, state) {
          if (state is TextsError) {
            return Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.text_bubble_fill,
                  title: S.of(context).texts,
                ),
                NoInternetWidget(
                  onRetry: () {
                    context
                        .read<TextsCubit>()
                        .getTexts(languageModel.id ?? '');
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is TextsLoading || state is TextsInitial;

          final List<TextModel> texts =
          state is TextsLoaded ? state.texts : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.text_bubble_fill,
                  title: S.of(context).texts,
                ),
                if (isLoading)
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final currentText = TextModel(
                          id: 'dummy_text_id_$index',
                          languageId: languageModel.id,
                          title: 'title',
                          body: 'body',
                        );

                        return SizedBox(
                          width: 150,
                          child: TextWidget(
                            textModel: currentText,
                            languageId: languageModel.id ?? '',
                          ),
                        );
                      },
                    ),
                  )
                else if (texts.isEmpty)
                  SizedBox(
                    height: 120,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            CupertinoIcons.text_bubble,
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
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: texts.length,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 150,
                          child: TextWidget(
                            textModel: texts[index],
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