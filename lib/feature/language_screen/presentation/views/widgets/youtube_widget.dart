import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/youtube_video_screen.dart';
import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../data/models/youtube_model.dart';
import '../../../../../generated/l10n.dart';

class YoutubeWidget extends StatelessWidget {
  final YoutubeModel youtubeModel;
  final VoidCallback? onCardTap;
  final bool isHorizontal; // للاستخدام في ListView أفقي

  const YoutubeWidget({
    super.key,
    required this.youtubeModel,
    this.onCardTap,
    this.isHorizontal = false,
  });

  String? _extractYoutubeId(String? url) {
    if (url == null || url.isEmpty) return null;
    final RegExp regExp = RegExp(
      r'(?:youtu\.be\/|youtube\.com\/(?:embed\/|v\/|watch\?v=|watch\?.+&v=))([^&?]+)',
      caseSensitive: false,
    );
    final match = regExp.firstMatch(url);
    return match?.group(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final videoId = _extractYoutubeId(youtubeModel.url);
    final thumbnailUrl = videoId != null
        ? 'https://img.youtube.com/vi/$videoId/hqdefault.jpg'
        : '';

    final title = youtubeModel.title ?? S.of(context).unknown_title;
    final description = youtubeModel.description ?? '';

    // تحديد الأبعاد حسب الاستخدام
    final double cardWidth = isHorizontal ? 280 : double.infinity;
    final double cardHeight = isHorizontal ? 240 : 265;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isHorizontal ? 8 : 16,
        vertical: 8,
      ),
      width: cardWidth,
      height: cardHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onCardTap ?? () => _openVideoScreen(context),
            borderRadius: BorderRadius.circular(28),
            splashColor: colorScheme.primary.withOpacity(0.1),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // 1. صورة الغلاف
                CachedNetworkImage(
                  imageUrl: thumbnailUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: colorScheme.surfaceContainerHighest,
                    child:  Center(
                      child:loadingWidget(
                          context
                          ,
                          size: 20
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.play_circle_outline, size: 48, color: Colors.grey),
                  ),
                ),

                // 2. Gradient Overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.45),
                        Colors.black.withOpacity(0.85),
                      ],
                    ),
                  ),
                ),

                // 3. المحتوى
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: _buildPlayButton(context),
                ),

                Positioned(
                    bottom: 2,
                    left: 2,
                    right: 2,
                    child:
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                )
,
                // Play Icon Overlay (وسط الصورة)
                Positioned.fill(
                  child: Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Color(0xFFCC0000),
                        size: 38,
                      ),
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


  Widget _buildPlayButton(BuildContext context) {

    return SizedBox(
      height: 46,
      child: IconButton(
        onPressed: () => _openVideoScreen(context),
        icon: const Icon(Icons.play_circle_fill, size: 22),
      ),
    );
  }

  void _openVideoScreen(BuildContext context) {
    if (youtubeModel.url?.isEmpty ?? true) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YoutubeVideoScreen(youtubeModel: youtubeModel),
      ),
    );
  }
}