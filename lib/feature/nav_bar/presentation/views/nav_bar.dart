import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../const/resource.dart';
import '../../../../core/widgets/app_animations.dart';
import '../../../favorites/presentation/views/favorite_screen.dart';
import '../../../languages/presentation/views/language_view.dart';
import '../../../setting/feature/presentation/setting_view.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> with TickerProviderStateMixin {
  final List<Widget> _pages = [FavoritesScreen(), LanguageView(), SettingsScreen()];
  List icons = [
    R.assetsImagesFavouriteSvg,
    R.assetsImagesHomeSvg,
    R.assetsImagesSettingSvg,
  ];
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Container(
            height: 60,
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.only(left: 32, right: 32, bottom: 12),
            decoration: BoxDecoration(
              // color: Theme.of(context).brightness == Brightness.dark
              //     ? const Color(0xff121931).withOpacity(.7)
              //     : const Color(0xffF3F4F5).withOpacity(.7),
              color: Theme.of(context).cardColor.withOpacity(.7),
              borderRadius: BorderRadius.circular(24),

              boxShadow: [
                // الطبقة الأولى: ظل قريب للتحديد
                BoxShadow(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.black.withOpacity(0.3)
                      : Colors.black.withOpacity(0.05),
                  offset: const Offset(0, 4),
                  blurRadius: 4,
                  spreadRadius: 0,
                ),
                // الطبقة الثانية: ظل بعيد للارتفاع
                BoxShadow(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.black.withOpacity(0.4)
                      : Colors.black.withOpacity(0.1),
                  offset: const Offset(0, 15),
                  blurRadius: 25,
                  spreadRadius: -5,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  _pages.length,
                  (index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        height: 4,
                        margin: EdgeInsets.only(bottom: 6),
                        width: _selectedIndex == index ? 20 : 0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      (_selectedIndex == index)
                          ? GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedIndex = index;
                                });
                              },

                              child: SvgPicture.asset(
                                color: _selectedIndex == index
                                    ? Theme.of(context).colorScheme.secondary
                                    : Theme.of(context).brightness ==
                                          Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                                icons[index],
                                height: 25,
                                width: 30,
                              ),
                            ).animateSlideTopToNormal(
                              duration: const Duration(milliseconds: 350),
                            )
                          : GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedIndex = index;

                                });
                              },

                              child: SvgPicture.asset(
                                color: _selectedIndex == index
                                    ? Theme.of(context).colorScheme.secondary
                                    : Theme.of(context).brightness ==
                                          Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                                icons[index],
                                height: 25,
                                width: 30,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
