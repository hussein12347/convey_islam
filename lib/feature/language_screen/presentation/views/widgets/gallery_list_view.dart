import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/models/galleries_model.dart';
import '../../manger/galleries_cubit.dart';
import 'gallery_widget.dart';

class GalleriesListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const GalleriesListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<GalleriesCubit, GalleriesState>(
        builder: (context, state) {
          if (state is GalleriesError) {
            return Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.photo_fill_on_rectangle_fill,
                  title: S.of(context).gallery,
                ),
                NoInternetWidget(
                  onRetry: () {
                    context
                        .read<GalleriesCubit>()
                        .getGalleries(languageModel.id ?? '');
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is GalleriesLoading ||
                  state is GalleriesInitial;

          final List<GalleriesModel> galleries =
          state is GalleriesLoaded
              ? state.galleriess
              : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.photo_fill_on_rectangle_fill,
                  title: S.of(context).gallery,
                ),

                if (isLoading)
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final currentGallery = GalleriesModel(
                          id: 'dummy_gallery_id_$index',
                          languageId: languageModel.id,
                          title: 'عنوان تجريبي للصورة',
                          description: 'وصف',
                          url: 'https://via.placeholder.com/300',
                        );

                        return SizedBox(
                          width: 160,
                          child: GalleryWidget(
                            galleryModel: currentGallery,
                            allGalleries: [currentGallery],
                            index: index,
                          ),
                        );
                      },
                    ),
                  )
                else if (galleries.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 28,
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.photo_on_rectangle,
                            size: 64,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant
                                .withOpacity(0.22),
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
                      itemCount: galleries.length,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final currentGallery = galleries[index];

                        return SizedBox(
                          width: 160,
                          child: GalleryWidget(
                            galleryModel: currentGallery,
                            allGalleries: galleries,
                            index: index,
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
