import 'package:convey_islam/feature/language_screen/presentation/manger/audio_language_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../../core/utils/audio_state/audio_cubit.dart';
import '../../../../../core/utils/audio_state/audio_state.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/audio_model.dart';
import 'audio_widget.dart';

class AudiosListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const AudiosListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isLargeScreen = constraints.maxWidth > 600;

          final cardWidth = isLargeScreen
              ? 320.0
              : constraints.maxWidth * 0.6;

          return BlocBuilder<AudioLanguageCubit, AudioLanguageState>(
            builder: (context, state) {
              if (state is AudioError) {
                return Column(
                  children: [
                    SectionHeader(
                      icon: CupertinoIcons.speaker_2_fill,
                      title: S.of(context).other_dawah_audios,
                    ),
                    NoInternetWidget(
                      onRetry: () {
                        context
                            .read<AudioLanguageCubit>()
                            .getAudios(languageModel.id ?? '');
                      },
                    ).animate().fadeIn(
                      duration: const Duration(milliseconds: 400),
                    ),
                  ],
                );
              }

              final isLoading =
                  state is AudioLoading || state is AudioInitial;

              final List<AudioModel> audios =
              state is AudioLoaded ? state.audios : [];

              return Skeletonizer(
                enabled: isLoading,
                child: Column(
                  children: [
                    SectionHeader(
                      icon: CupertinoIcons.speaker_2_fill,
                      title: S.of(context).other_dawah_audios,
                    ),

                    if (isLoading)
                      SizedBox(
                        height: 170,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20.0,
                            vertical: 8.0,
                          ),
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: 4,
                          separatorBuilder: (context, index) =>
                          const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            final currentAudio = AudioModel(
                              id: index.toString(),
                              languageId: languageModel.id,
                              title: 'عنوان المقطع الصوتي',
                              description:
                              'وصف مختصر للمقطع الصوتي...',
                              url: 'dummy_url',
                            );

                            return SizedBox(
                              width: cardWidth,
                              child: AudioWidget(
                                audioModel: currentAudio,
                                flagUrl: languageModel.imgUrl,
                              ),
                            )
                                .animate()
                                .fadeIn(
                              delay: Duration(
                                milliseconds: 100 * index,
                              ),
                              duration: const Duration(
                                milliseconds: 500,
                              ),
                            )
                                .slideX(
                              begin: 0.2,
                              end: 0,
                              curve: Curves.easeOutQuart,
                              duration: const Duration(
                                milliseconds: 500,
                              ),
                            );
                          },
                        ),
                      )
                    else if (audios.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 28,
                        ),
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                CupertinoIcons.speaker_2_fill,
                                size: 62,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant
                                    .withOpacity(0.22),
                              ),
                              Transform.rotate(
                                angle: -0.65,
                                child: Container(
                                  width: 76,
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
                        height: 170,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20.0,
                            vertical: 8.0,
                          ),
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: audios.length,
                          separatorBuilder: (context, index) =>
                          const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            final currentAudio = audios[index];

                            return SizedBox(
                              width: cardWidth,
                              child: AudioWidget(
                                audioModel: currentAudio,
                                flagUrl: languageModel.imgUrl,
                              ),
                            )
                                .animate()
                                .fadeIn(
                              delay: Duration(
                                milliseconds: 100 * index,
                              ),
                              duration: const Duration(
                                milliseconds: 500,
                              ),
                            )
                                .slideX(
                              begin: 0.2,
                              end: 0,
                              curve: Curves.easeOutQuart,
                              duration: const Duration(
                                milliseconds: 500,
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
