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

  const GalleriesListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<GalleriesCubit, GalleriesState>(
        builder: (context, state) {
          if (state is GalleriesError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<GalleriesCubit>().getGalleries(languageModel.id ?? '');
              },
            );
          }

          final isLoading = state is GalleriesLoading || state is GalleriesInitial;
          final List<GalleriesModel> galleries = (state is GalleriesLoaded) ? state.galleriess : [];

          return Skeletonizer(
            enabled: isLoading,
            child: (galleries.isEmpty
            )?SizedBox.shrink():Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.photo_fill_on_rectangle_fill,
                  title:S.of(context).gallery,
                ),
                SizedBox(
                  height: 200,

                  child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: isLoading ? 4 : galleries.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  itemBuilder: (context, index) {
                    final currentGallery = isLoading
                        ? GalleriesModel(
                      // تغيير الـ id الوهمي لمنع التعارض
                      id: 'dummy_gallery_id_$index',
                      languageId: languageModel.id,
                      title: 'عنوان تجريبي للصورة',
                      description: 'وصف',
                      url: 'https://via.placeholder.com/300',
                    )
                        : galleries[index];

                    return SizedBox(
                      width: 160,
                      child: GalleryWidget(
                        galleryModel: currentGallery,
                        allGalleries: isLoading ? [currentGallery] : galleries,
                        index: index,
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