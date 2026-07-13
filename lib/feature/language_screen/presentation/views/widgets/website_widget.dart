import 'dart:ui'; // مطلوب لـ BackdropFilter
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/website_model.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/website_screen_details.dart';

class WebsiteWidget extends StatelessWidget {
  final WebsiteModel websiteModel;

  const WebsiteWidget({super.key, required this.websiteModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final url = websiteModel.url ?? '';
    final title = (websiteModel.title != null && websiteModel.title!.isNotEmpty)
        ? websiteModel.title!
        : S.of(context).unknown_website;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WebsiteDetailsScreen(websiteModel: websiteModel),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16), // زوايا أكثر نعومة
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. QR Code - يأخذ المساحة بالكامل
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: QrImageView(
                  data: url,
                  version: QrVersions.auto,
                  backgroundColor: Colors.white,
                ),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
                      color: colorScheme.primary.withOpacity(0.85), // الشفافية المطلوبة
                      child: Text(
                        title,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}