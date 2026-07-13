import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/website_model.dart';

class WebsiteDetailsScreen extends StatelessWidget {
  final WebsiteModel websiteModel;

  const WebsiteDetailsScreen({super.key, required this.websiteModel});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  void _shareWebsite(String title, String url) {
    Share.share('$title\n$url', subject: title);
  }

  @override
  Widget build(BuildContext context) {
    // تعريف الثيم لاستخدامه في الألوان والخطوط
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final url = websiteModel.url ?? '';
    final title = (websiteModel.title != null && websiteModel.title!.isNotEmpty)
        ? websiteModel.title!
        : S.of(context).unknown_website;

    final description = (websiteModel.description != null && websiteModel.description!.isNotEmpty)
        ? websiteModel.description!
        : S.of(context).no_description;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // كارت الـ QR Code
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: colorScheme.surface, // لون الخلفية من الثيم
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.shadow.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: QrImageView(
                data: url,
                version: QrVersions.auto,
                size: 250.0,
                // استخدام لون الـ onSurface للـ QR لضمان التباين
                eyeStyle: QrEyeStyle(color: colorScheme.onSurface, eyeShape: QrEyeShape.square),
                dataModuleStyle: QrDataModuleStyle(color: colorScheme.onSurface, dataModuleShape: QrDataModuleShape.square),
              ),
            ),
            const SizedBox(height: 24),
            // العنوان
            Text(
              title,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            // الوصف
            Text(
              description,
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            // الأزرار
            Row(
              children: [
                // زر المشاركة
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _shareWebsite(title, url),
                    icon: const Icon(Icons.share_rounded),
                    label: Text(S.of(context).share),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: colorScheme.primary),
                      foregroundColor: colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // زر الفتح
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchUrl(url),
                    icon: const Icon(Icons.open_in_browser_rounded),
                    label: Text(S.of(context).open_website),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}