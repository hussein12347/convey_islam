import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../../const/resource.dart';
import '../../../data/models/quote_model.dart';
import 'package:auto_size_text/auto_size_text.dart';

class QuoteWidget extends StatelessWidget {
  final QuoteModel quoteModel;

  const QuoteWidget({
    super.key,
    required this.quoteModel,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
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

                // Decorative ornaments
                Positioned(
                  top: -10,
                  left: -10,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: 0.08, // أقل opacity للزخارف
                      child: Image.asset(
                        R.assetsImagesOrnamentPng,
                        width: 170,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: -10,
                  right: -10,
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
                Positioned(
                  top: -10,
                  right: 5,
                  child: Icon(
                    Icons.format_quote_rounded,
                    size: 60,
                    color: colorScheme.primary.withOpacity(0.1),
                  ),
                ),

          Center(
          child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AutoSizeText(
            quoteModel.quote ?? '',
            textAlign: TextAlign.justify,
            maxLines:5,
            minFontSize: 10,
            stepGranularity: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,

              height: 1.6,
              letterSpacing: 0.3,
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
}