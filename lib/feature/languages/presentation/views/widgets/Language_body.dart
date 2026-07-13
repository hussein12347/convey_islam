import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../data/models/language_model.dart';
import '../../manger/lang_cubit.dart';
import 'language_widget.dart';
import 'language_grid_widget.dart';

class LanguageBody extends StatelessWidget {
  final bool isGrid;

  const LanguageBody({
    super.key,
    required this.isGrid,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    int crossAxisCount;
    if (screenWidth >= 1200) {
      crossAxisCount = 6;
    } else if (screenWidth >= 900) {
      crossAxisCount = 5;
    } else if (screenWidth >= 600) {
      crossAxisCount = 4;
    } else if (screenWidth >= 400) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    return BlocBuilder<LangCubit, LangState>(
      builder: (context, state) {
        if (state is LangError) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: NoInternetWidget(
                onRetry: () {
                  context.read<LangCubit>().getLanguages(isRefresh: true);
                },
              ),
            ),
          );
        }

        List<LanguageModel> currentLanguages = [];
        bool isLoadingMore = false;
        bool isInitialLoading = state is LangInitial || state is LangLoading;

        if (state is LangLoaded) {
          currentLanguages = state.languages;
        } else if (state is LangPaginationLoading) {
          currentLanguages = state.languages;
          isLoadingMore = true;
        }

        final itemCount = isInitialLoading
            ? (isGrid ? crossAxisCount * 4 : 6)
            : currentLanguages.length;

        return SliverMainAxisGroup(
          slivers: [
            SliverSkeletonizer(
              enabled: isInitialLoading,
              child: isGrid
                  ? SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: itemCount,
                  itemBuilder: (context, index) {
                    return LanguageGridWidget(
                      language: isInitialLoading ? null : currentLanguages[index],
                    );
                  },
                ),
              )
                  : SliverList.builder(
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  return LanguageWidget(
                    language: isInitialLoading ? null : currentLanguages[index],
                  );
                },
              ),
            ),
            if (isLoadingMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: Center(
                    child: loadingWidget(context, size: 30),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}