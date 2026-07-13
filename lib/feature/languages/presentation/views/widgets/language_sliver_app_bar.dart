import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../const/resource.dart';
import '../../../../../core/utils/styles/app_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../manger/lang_cubit.dart';

class LanguageSliverAppBar extends StatelessWidget {
  const LanguageSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentGold = Color(0xFFD4AF37);

    return SliverAppBar(
      pinned: true,
      expandedHeight: 260,
      collapsedHeight: 65,
      elevation: 0,
      stretch: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.75),
      surfaceTintColor: Colors.transparent,
      centerTitle: false,
      title: Text.rich(
        TextSpan(
          children: const [
            TextSpan(
              text: 'Convey',
              style: TextStyle(color: Colors.white),
            ),
            TextSpan(
              text: ' Islam',
              style: TextStyle(color: accentGold),
            ),
          ],
        ),
        style: AppStyles.bold24(context).copyWith(
          shadows: const [
            Shadow(
              blurRadius: 8,
              color: Colors.black54,
              offset: Offset(0, 2),
            ),
          ],
        ),
      ),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
          child: FlexibleSpaceBar(
            collapseMode: CollapseMode.parallax,
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  R.assetsImagesLanguageBackgroundJpg,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xff1E3A8A).withOpacity(0.3),
                        Colors.black.withOpacity(0.8),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 24,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            S.of(context).select_your_language,
                            style: AppStyles.semiBold20(context).copyWith(
                              color: Colors.white,
                              shadows: const [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 3,
                            width: 40,
                            decoration: BoxDecoration(
                              color: accentGold,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ],
                      ),
                      BlocBuilder<LangCubit, LangState>(
                        builder: (context, state) {
                          if (state is! LangLoaded) return const SizedBox.shrink();

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.15),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.public_rounded,
                                  color: accentGold,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${state.totalCount} ${S.of(context).language}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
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