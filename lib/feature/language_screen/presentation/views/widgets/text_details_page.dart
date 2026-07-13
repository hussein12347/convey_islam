import 'package:flutter/material.dart';
import '../../../../../const/resource.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/text_model.dart';

class TextDetailsPage extends StatelessWidget {
  final TextModel textModel;

  const TextDetailsPage({super.key, required this.textModel});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
  
      body: SafeArea(
        child: Stack(

          children: [
            Positioned.fill(
              child: Image.asset(
                Theme.of(context).brightness == Brightness.light?R.assetsImagesAppBackgroundLightJpg:R.assetsImagesAppBackgroundDarkJpg,
                fit: BoxFit.cover,
                opacity: const AlwaysStoppedAnimation(.5),
              ),
            ),

            Center(
              child: SelectionArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  // إضافة مسافات خارجية لكي تظهر البطاقات والظلال بشكل جميل
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Column(
                    children: [
                      // 2. بطاقة العنوان (مستوحاة من تصميماتك الاحترافية السابقة)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              colorScheme.primary.withOpacity(0.15),
                              colorScheme.primary.withOpacity(0.05),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: colorScheme.primary.withOpacity(0.15),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          textModel.title ?? '',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: colorScheme.primary,
                            height: 1.4,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 3. بطاقة المحتوى (النص الأساسي)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: colorScheme.shadow.withOpacity(0.06),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                          border: Border.all(
                            color: colorScheme.outlineVariant.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              textModel.body?.trim() ?? '',
                              style: TextStyle(
                                fontSize: 18,
                                height: 1.9, // ارتفاع سطر ممتاز للقراءة المريحة
                                color: colorScheme.onSurface.withOpacity(0.85),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40), // مسافة سفلية إضافية للتمرير المريح
                    ],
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