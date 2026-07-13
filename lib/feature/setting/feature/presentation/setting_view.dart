import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme_and_local/theme_and_local_cubit.dart';
import '../../../../../generated/l10n.dart';
import '../../../../const/resource.dart';
import 'widgets/font_size_dialog.dart';
import 'widgets/language_bottom_sheet.dart';
import 'widgets/setting_tile_widget.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocBuilder<ThemeAndLocalCubit, ThemeAndLocalState>(
        builder: (context, state) {
          return Stack(
            children:[
              Positioned.fill(
                child: Image.asset(
                  Theme.of(context).brightness == Brightness.light?R.assetsImagesAppBackgroundLightJpg:R.assetsImagesAppBackgroundDarkJpg,
                  fit: BoxFit.cover,
                  opacity: const AlwaysStoppedAnimation(.5),
                ),
              ),
              SafeArea(
                bottom: false,
                child: CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          S.of(context).settings,
                          style: textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                            letterSpacing: -0.5,
                            fontSize: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Text(
                            S.of(context).preferences,
                            style: textTheme.labelLarge?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerHighest.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: colorScheme.outlineVariant.withOpacity(0.2),
                              ),
                            ),
                            child: Column(
                              children: [
                                SettingTileWidget(
                                  leadingIcon: state.isDark
                                      ? Icons.dark_mode_rounded
                                      : Icons.light_mode_rounded,
                                  iconBackgroundColor: Colors.indigoAccent,
                                  title: S.of(context).darkMode,
                                  trailing: Switch.adaptive(
                                    value: state.isDark,
                                    activeColor: colorScheme.primary,
                                    onChanged: (_) {
                                      context.read<ThemeAndLocalCubit>().toggleTheme();
                                    },
                                  ),
                                ),
                                Divider(
                                  height: 1,
                                  indent: 72,
                                  endIndent: 24,
                                  color: colorScheme.outlineVariant.withOpacity(0.3),
                                ),
                                SettingTileWidget(
                                  leadingIcon: Icons.translate_rounded,
                                  iconBackgroundColor: Colors.blueAccent,
                                  title: S.of(context).selectLanguage,
                                  trailingValue: state.locale.toUpperCase(),
                                  showChevron: true,
                                  onTap: () => LanguageBottomSheet.show(context, state.locale),
                                ),
                                Divider(
                                  height: 1,
                                  indent: 72,
                                  endIndent: 24,
                                  color: colorScheme.outlineVariant.withOpacity(0.3),
                                ),
                                SettingTileWidget(
                                  leadingIcon: Icons.format_size_rounded,
                                  iconBackgroundColor: Colors.orangeAccent,
                                  title: S.of(context).textSize,
                                  trailingValue: '${(state.textScaleFactor * 100).round()}%',
                                  showChevron: true,
                                  onTap: () => FontSizeDialog.show(context),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ],
                            ),
              ),]
          );
        },
      ),
    );
  }
}