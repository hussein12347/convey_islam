import 'package:flutter/material.dart';

import '../../../../../const/resource.dart';
import '../../../../../core/widgets/app_animations.dart';
import '../../../../languages/presentation/views/language_view.dart';
import '../../../../nav_bar/presentation/views/nav_bar.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            R.assetsImagesIconPng,
            width: 200,
            height: 200,
          ).animateZoomInStart(duration: const Duration(milliseconds: 1000)),
          SizedBox(height: 10),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Convey',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineLarge?.copyWith(fontSize: 35),
                ),
                Text(
                  ' Islam',
                  style: Theme.of(context).textTheme.headlineLarge
                      ?.copyWith(color: Color(0xff016269), fontSize: 35),
                ),
              ],
            )
                .animateScaleNFadeHorizontal(
              delay: const Duration(milliseconds: 1000),
              duration: const Duration(milliseconds: 1000),
            )
                .animateShimmer(
              delay: const Duration(milliseconds: 1500),
              duration: const Duration(milliseconds: 2500),
              onComplete: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => NavBar()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
