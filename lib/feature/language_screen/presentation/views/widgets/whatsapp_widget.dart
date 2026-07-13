import 'dart:ui';
import 'package:auto_size_text/auto_size_text.dart'; // 👈 استيراد الحزمة هنا
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../const/resource.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/whatsapp_model.dart';

class WhatsappWidget extends StatelessWidget {
  final WhatsappModel whatsappModel;

  const WhatsappWidget({super.key, required this.whatsappModel});

  Future<void> _openWhatsapp(BuildContext context, String? number) async {
    if (number == null || number.isEmpty) return;

    HapticFeedback.lightImpact();

    final cleanNumber = number.replaceAll(RegExp(r'[^0-9+]'), '');
    final Uri whatsappUri = Uri.parse('https://wa.me/$cleanNumber');

    try {
      if (!await launchUrl(whatsappUri, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(S.of(context).open_whatsapp_error)),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).open_whatsapp_error)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final name = (whatsappModel.name != null && whatsappModel.name!.isNotEmpty)
        ? whatsappModel.name!
        : S.of(context).whatsapp_contact;

    return GestureDetector(
      onTap: () => _openWhatsapp(context, whatsappModel.number),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // 1. صورة الخلفية
              Positioned.fill(
                child: Container(
                  color: colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(R.assetsImagesImgPng, fit: BoxFit.cover),
                  ),
                ),
              ),

              // 2. العنوان مع تأثير Glassmorphism حقيقي
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                      // لون شبه شفاف ليعطي تأثير الزجاج
                      color: colorScheme.primary.withOpacity(0.85),
                      child: AutoSizeText( // 👈 تم التبديل إلى AutoSizeText
                        name,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onPrimary,
                        ),
                        maxLines: 1,
                        minFontSize: 10, // 👈 الحد الأدنى لتصغير الخط
                        stepGranularity: 1, // 👈 يصغر درجة بدرجة لنعومة التغيير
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