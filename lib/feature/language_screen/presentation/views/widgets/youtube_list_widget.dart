import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/youtube_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/models/youtube_model.dart';
import '../../manger/youtube_cubit.dart';
// import 'youtube_widget.dart';

class YoutubeListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const YoutubeListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<YoutubeCubit, YoutubeState>(
        builder: (context, state) {
          if (state is YoutubeError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<YoutubeCubit>().getYoutube(languageModel.id ?? '');
              },
            );
          }

          final isLoading = state is YoutubeLoading || state is YoutubeInitial;
          final List<YoutubeModel> youtubeList = (state is YoutubeLoaded) ? state.youtube : [];

          return Skeletonizer(
            enabled: isLoading,
            child: (
              youtubeList.isEmpty
            )?SizedBox.shrink():Column(
              children: [
                SectionHeader(
                  icon:CupertinoIcons.play_rectangle_fill,
                  title:S.of(context).videos,
                ),
                SizedBox(
                  height: 180,

                  child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: isLoading ? 4 : youtubeList.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  itemBuilder: (context, index) {
                    final currentVideo = isLoading
                        ? YoutubeModel(
                      id: 'dummy_youtube_$index',
                      languageId: languageModel.id,
                      title: 'عنوان تجريبي لفيديو يوتيوب',
                      description: 'وصف تجريبي لمحتوى الفيديو...',
                      url: 'https://youtu.be/dummy',
                    )
                        : youtubeList[index];

                    return SizedBox(
                      width: 250,
                      child: YoutubeWidget(
                        youtubeModel: currentVideo,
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