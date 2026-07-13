import 'package:convey_islam/core/utils/styles/app_styles.dart';
import 'package:convey_islam/core/widgets/app_animations.dart';
import 'package:convey_islam/feature/languages/presentation/views/widgets/Language_body.dart';
import 'package:convey_islam/feature/languages/presentation/views/widgets/language_sliver_app_bar.dart';
import 'package:convey_islam/feature/languages/presentation/views/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../const/resource.dart';
import '../manger/lang_cubit.dart';

class LanguageView extends StatefulWidget {
  const LanguageView({super.key});

  @override
  State<LanguageView> createState() => _LanguageViewState();
}

class _LanguageViewState extends State<LanguageView> {
  bool isGrid = false;
  bool isLoadingPrefs = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadPreferences();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<LangCubit>().getLanguages();
    }
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isGrid = prefs.getBool('isGrid') ?? false;
      isLoadingPrefs = false;
    });
  }

  Future<void> _toggleGrid() async {
    setState(() {
      isGrid = !isGrid;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isGrid', isGrid);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<LangCubit>().getLanguages(isRefresh: true);
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                Theme.of(context).brightness == Brightness.light
                    ? R.assetsImagesAppBackgroundLightJpg
                    : R.assetsImagesAppBackgroundDarkJpg,
                fit: BoxFit.cover,
                opacity: const AlwaysStoppedAnimation(.5),
              ),
            ),
            CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                const LanguageSliverAppBar(),
                SearchWidget(
                  isGrid: isGrid,
                  isLoadingPrefs: isLoadingPrefs,
                  onToggle: _toggleGrid,
                ),
                LanguageBody(isGrid: isGrid),
                const SliverToBoxAdapter(
                  child: SizedBox(height: kBottomNavigationBarHeight + 50),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}