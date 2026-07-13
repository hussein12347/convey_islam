import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../../language_screen/presentation/views/language_screen.dart';
import '../../../data/models/language_model.dart';
import '../../manger/lang_cubit.dart';

class LanguageWidget extends StatelessWidget {
  const LanguageWidget({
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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: Colors.transparent, // 👈 جعل الخلفية شفافة
        elevation: 0, // 👈 إزالة الارتفاع (الظل)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: colorScheme.outlineVariant.withOpacity(0.4), // 👈 الإبقاء على الحدود بلمسة شفافة لتحديد الشكل
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LanguageScreen(languageModel: model),
            ),
          ),
          highlightColor: colorScheme.primary.withOpacity(0.05),
          splashColor: colorScheme.primary.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: colorScheme.surfaceContainerHighest.withOpacity(0.5), // 👈 جعل خلفية الصورة شفافة قليلاً أيضاً
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme.shadow.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: model.imgUrl?.isNotEmpty == true
                      ? CachedNetworkImage(
                    imageUrl: model.imgUrl!,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: loadingWidget(
                         context
                         ,
                          size: 20
                        ),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Icon(
                      Icons.flag_rounded,
                      color: colorScheme.onSurfaceVariant,
                      size: 28,
                    ),
                  )
                      : Icon(
                    Icons.flag_rounded,
                    color: colorScheme.onSurfaceVariant,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${model.titleAr} - ${model.title}',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface,
                          letterSpacing: 0.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    context.read<LangCubit>().toggleFavorite(model);
                  },
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => ScaleTransition(
                      scale: animation,
                      child: child,
                    ),
                    child: Icon(
                      isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      key: ValueKey<bool>(isFav),
                      color: isFav ? Colors.redAccent : colorScheme.onSurfaceVariant.withOpacity(0.5),
                      size: 26,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}