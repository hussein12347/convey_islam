import 'dart:ui';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/text_details_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../const/resource.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/text_model.dart';
import '../../manger/texts_cubit.dart';

class TextWidget extends StatelessWidget {
  final TextModel textModel;
  final String languageId;

  const TextWidget({
    super.key,
    required this.textModel,
    required this.languageId,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TextDetailsPage(textModel: textModel),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: colorScheme.outlineVariant.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.surface.withOpacity(0.4),
                    colorScheme.surface.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(

                children: [
                  Positioned(
                    top: -20,
                    left: -20,
                    child: IgnorePointer(
                      child: Opacity(
                        opacity: 0.08,
                        child: Image.asset(
                          R.assetsImagesOrnamentPng,
                          width: 170,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -20,
                    right: -20,
                    child: IgnorePointer(
                      child: Transform.rotate(
                        angle: 3.1415926,
                        child: Opacity(
                          opacity: 0.08,
                          child: Image.asset(
                            R.assetsImagesOrnamentPng,
                            width: 170,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: Text(
                        textModel.title ?? '',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: colorScheme.onSurface,
                          height: 1.6,
                          letterSpacing: 0.3,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
