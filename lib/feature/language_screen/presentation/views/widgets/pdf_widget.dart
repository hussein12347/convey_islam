import 'package:cached_network_image/cached_network_image.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/pdf_viewer_screen.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

// تأكد من مسار ملف الأنيميشن الخاص بك هنا
import '../../../../../core/widgets/app_animations.dart';
import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/pdf_model.dart';

class PdfWidget extends StatelessWidget {
  final PdfModel pdfModel;
  final VoidCallback? onCardTap;
  final VoidCallback? onReadTap;

  const PdfWidget({
    super.key,
    required this.pdfModel,
    this.onCardTap,
    this.onReadTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final title = pdfModel.title?.isNotEmpty == true
        ? pdfModel.title!
        : S.of(context).unknown_title;
    final description = pdfModel.description?.isNotEmpty == true
        ? pdfModel.description!
        : S.of(context).unknown_description;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. الغلاف كخلفية
            Hero(
              tag: pdfModel.id ?? UniqueKey().toString(),
              child: CachedNetworkImage(
                imageUrl: pdfModel.imageUrl ?? '',
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child:loadingWidget(
                          context
                          ,
                          size: 20
                      ),
                    ),
                  ),
                ),
                errorWidget: (_, __, ___) => Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: colorScheme.onSurfaceVariant.withOpacity(0.5),
                    size: 40,
                  ),
                ),
              ),
            ),

            // 2. التدرج اللوني (Gradient) لضمان وضوح النص
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.0),
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.9),
                  ],
                  stops: const [0.0, 0.4, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // 3. المحتوى المتفاعل مع الأنيميشن
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onCardTap ?? () => _openPdfViewer(context),
                highlightColor: Colors.white.withOpacity(0.1),
                splashColor: Colors.white.withOpacity(0.2),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        SizedBox(),
                          _buildBadge(context).animateRightLeft(
                            delay: const Duration(milliseconds: 200),
                            isFromStart: true,
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                      Text(
                        title,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.2,
                          letterSpacing: -0.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).animateBottomToTop(
                        delay: const Duration(milliseconds: 300),
                      ),
                      const SizedBox(height: 5),

                      // الوصف يظهر بعد العنوان مباشرة
                      Text(
                        description,
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).animateBottomToTop(
                        delay: const Duration(milliseconds: 400),
                      ),
                      const Spacer(),


                      // زر القراءة يظهر في النهاية مع تأثير لمعان (Shimmer) خفيف لجذب الانتباه
                      _buildReadButton(context)
                          .animateBottomToTop(
                        delay: const Duration(milliseconds: 500),
                      )
                          .animateShimmer(
                        delay: const Duration(milliseconds: 1500),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animateZoomInStart(duration: const Duration(milliseconds: 500));
  }

  Widget _buildBadge(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.picture_as_pdf_rounded,
                size: 14,
                color: Colors.redAccent,
              ),
              const SizedBox(width: 6),
              Text(
                "PDF",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadButton(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 32, // قمت بزيادة الارتفاع قليلاً ليكون أسهل في النقر (Touch Target)
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary.withOpacity(0.8),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        onPressed: onReadTap ?? () => _openPdfViewer(context),
        icon: const Icon(Icons.auto_stories_rounded, size: 20),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            S.of(context).read_booklet,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  void _openPdfViewer(BuildContext context) {
    if (pdfModel.url == null || pdfModel.url!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PDF URL is empty'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerScreen(
          pdfUrl: pdfModel.url!,
          title: pdfModel.title ?? 'PDF',
        ),
      ),
    );
  }
}