import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../../language_screen/presentation/views/language_screen.dart';
import '../../../data/models/language_model.dart';
import '../../manger/lang_cubit.dart';

class LanguageGridWidget extends StatelessWidget {
  const LanguageGridWidget({
    super.key,
    this.language,
  });

  final LanguageModel? language;

  @override
  Widget build(BuildContext context) {
    final model = language ??
        LanguageModel(
          title: 'Español',
          titleAr: 'الإسبانية',
          imgUrl: '',
          isFavorite: false,
        );

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final bool isFav = model.isFavorite ?? false;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.outlineVariant.withOpacity(0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19), // أقل بدرجة من الحاوية لتجنب تداخل الحواف
        child: Stack(
          fit: StackFit.expand, // يجعل الـ Stack يملأ مساحة الـ Grid بالكامل
          children: [
            // 1. صورة الخلفية (تغطي الكارت بالكامل)
            model.imgUrl?.isNotEmpty == true
                ? CachedNetworkImage(
              imageUrl: model.imgUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: loadingWidget(
                      context
                      ,
                      size: 20
                  ),
                ),
              ),
              errorWidget: (_, __, ___) => Container(
                color: colorScheme.surfaceContainerHighest,
                child: Icon(
                  Icons.flag_rounded,
                  color: colorScheme.onSurfaceVariant.withOpacity(0.5),
                  size: 40,
                ),
              ),
            )
                : Container(
              color: colorScheme.surfaceContainerHighest,
              child: Icon(
                Icons.flag_rounded,
                color: colorScheme.onSurfaceVariant.withOpacity(0.5),
                size: 40,
              ),
            ),

            // 2. تدرج لوني في الأسفل (Gradient Overlay) لضمان وضوح النص الأبيض دائماً
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 70,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black87,
                      Colors.black45,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // 3. تأثير الضغط (Ripple Effect) يغطي الكارت
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LanguageScreen(languageModel: model),
                  ),
                ),
                highlightColor: Colors.white.withOpacity(0.1),
                splashColor: Colors.white.withOpacity(0.2),
              ),
            ),

            // 4. النصوص في الأسفل
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    model.titleAr ?? '',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // نص أبيض ليظهر فوق التدرج الأسود
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    model.title ?? '',
                    style: textTheme.labelMedium?.copyWith(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            Positioned(
              top: 10,
              right: 10,
              child: ClipOval(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        highlightColor: Colors.white.withOpacity(0.1),
                        splashColor: Colors.white.withOpacity(0.2),
                        onTap: () {
                          context.read<LangCubit>().toggleFavorite(model);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) => ScaleTransition(
                              scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
                              ),
                              child: child,
                            ),
                            child: Icon(
                              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              key: ValueKey<bool>(isFav),
                              color: isFav ? Colors.redAccent : Colors.white.withOpacity(0.9),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}