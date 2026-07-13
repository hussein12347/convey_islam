import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../generated/l10n.dart';
import '../../manger/lang_cubit.dart';

class SearchWidget extends StatelessWidget {
  final bool isGrid;
  final bool isLoadingPrefs;
  final VoidCallback onToggle;

  const SearchWidget({
    super.key,
    required this.isGrid,
    required this.isLoadingPrefs,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _SearchHeaderDelegate(
        isGrid: isGrid,
        isLoadingPrefs: isLoadingPrefs,
        onToggle: onToggle,
      ),
    );
  }
}

class _SearchHeaderDelegate extends SliverPersistentHeaderDelegate {
  final bool isGrid;
  final bool isLoadingPrefs;
  final VoidCallback onToggle;

  _SearchHeaderDelegate({
    required this.isGrid,
    required this.isLoadingPrefs,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
        child: Container(
          height: maxExtent,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.75),
            borderRadius: const BorderRadius.only(
              bottomRight: Radius.circular(24),
              bottomLeft: Radius.circular(24),
            )
          ),
          // padding: EdgeInsets.symmetric(horizontal: overlapsContent?8:16, vertical:  overlapsContent?0:12),
          padding: EdgeInsets.only(right: overlapsContent?8:16,left: 16, top:  overlapsContent?0:12, bottom:  overlapsContent?0:12),
          alignment: Alignment.center,
          child: BlocBuilder<LangCubit, LangState>(
            builder: (context, state) => (state is LangError)
                ? const SizedBox()
                : Skeletonizer(
              enabled: state is LangLoading,
              child: Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      onChange: (value) {
                        context.read<LangCubit>().searchLanguages(value);
                      },
                      hintText: S.of(context).searchForLanguage,
                      prefixIcon: Icons.search,
                      controller: null,
                    ),
                  ),
                  if (!isLoadingPrefs)
                    IconButton(
                      onPressed: onToggle,
                      icon: Icon(
                        isGrid
                            ? CupertinoIcons.list_bullet
                            : CupertinoIcons.rectangle_grid_2x2,
                      ),
                    )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 80.0;

  @override
  double get minExtent => 70.0;

  @override
  bool shouldRebuild(covariant _SearchHeaderDelegate oldDelegate) {
    return isGrid != oldDelegate.isGrid || isLoadingPrefs != oldDelegate.isLoadingPrefs;
  }
}