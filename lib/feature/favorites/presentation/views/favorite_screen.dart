import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../const/resource.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../../../../generated/l10n.dart';
import '../../../languages/data/models/language_model.dart';
import '../../../languages/presentation/manger/lang_cubit.dart';
import '../../../languages/presentation/views/widgets/language_widget.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool isLoading = true;
  List<LanguageModel> favoriteLanguages = [];
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchFavorites();
  }

  Future<void> _fetchFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final repo = context.read<LangCubit>().langRepo;
    final result = await repo.getFavoritesFromServer();

    if (!mounted) return;

    result.fold(
          (failure) {
        setState(() {
          errorMessage = failure.errMessage;
          isLoading = false;
        });
      },
          (languages) {
        setState(() {
          favoriteLanguages = List.from(languages);
          isLoading = false;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return BlocListener<LangCubit, LangState>(
      listener: (context, state) async {
        final prefs = await SharedPreferences.getInstance();
        final savedFavs = prefs.getStringList('favoriteLanguages') ?? [];

        setState(() {
          favoriteLanguages.removeWhere((lang) => !savedFavs.contains(lang.id));

          List<LanguageModel> currentLanguages = [];
          if (state is LangLoaded) {
            currentLanguages = state.languages;
          } else if (state is LangPaginationLoading) {
            currentLanguages = state.languages;
          }

          for (var lang in currentLanguages) {
            if (savedFavs.contains(lang.id)) {
              final isAlreadyExists = favoriteLanguages.any((fav) => fav.id == lang.id);
              if (!isAlreadyExists) {
                favoriteLanguages.add(lang.copyWith(isFavorite: true));
              }
            }
          }
        });
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: () async => await _fetchFavorites(),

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
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            S.of(context).favorites,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (isLoading)
                      SliverFillRemaining(
                        child: Center(
                          child: loadingWidget(context, size: 20),
                        ),
                      )
                    else if (errorMessage != null)
                      SliverFillRemaining(
                        child: Center(child: NoInternetWidget(
                          onRetry: () async {
                           await _fetchFavorites();
                          },
                        )),
                      )
                    else if (favoriteLanguages.isEmpty)
                        SliverFillRemaining(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.favorite_border_rounded,
                                  size: 80,
                                  color: colorScheme.onSurfaceVariant.withOpacity(0.3),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  S.of(context).noFavoritesYet,
                                  style: textTheme.titleLarge?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.only(bottom: kBottomNavigationBarHeight + 50),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                return LanguageWidget(language: favoriteLanguages[index]);
                              },
                              childCount: favoriteLanguages.length,
                            ),
                          ),
                        ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}