import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../const/resource.dart';
import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../../languages/data/models/language_model.dart';

class LanguageTitleWidget extends StatelessWidget {
  const LanguageTitleWidget({
    super.key,
    required this.languageModel,
  });

  final LanguageModel languageModel;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        child:  Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  height: 80,
                  width: 110,
                  fit: BoxFit.cover,
                  imageUrl: languageModel.imgUrl ?? '',
                  placeholder: (context, url) =>  SizedBox(
                    height: 80,
                    width: 110,
                    child: Center(
                      child:loadingWidget(
                          context
                          ,
                          size: 20
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                  const SizedBox(
                    height: 80,
                    width: 110,
                    child: Icon(
                      Icons.error,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  languageModel.titleAr ?? '',
                  style:  TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color:Theme.of(context).colorScheme.secondary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  languageModel.title ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFC49A5E),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 90,
              width: 90,
              child: Image.asset(
                R.assetsImagesIslamImagePng,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
