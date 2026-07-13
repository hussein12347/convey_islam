import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme_and_local/theme_and_local_cubit.dart';
import '../../../../../generated/l10n.dart'; // لا تنسى الاستدعاء هنا

class FontSizeDialog {
  static void show(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.6),
      builder: (_) {
        return BlocBuilder<ThemeAndLocalCubit, ThemeAndLocalState>(
          builder: (context, state) {
            final scale = state.textScaleFactor;

            return Dialog(
              backgroundColor: colorScheme.surface,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.orangeAccent.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          S.of(context).fontSample,
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w600,
                            color: Colors.orangeAccent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      S.of(context).textSize,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(scale * 100).round()}%',
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        _buildControlButton(
                          icon: Icons.text_decrease_rounded,
                          isEnabled: scale > 0.8,
                          colorScheme: colorScheme,
                          onTap: () {
                            context.read<ThemeAndLocalCubit>().changeTextScale(
                              (scale - 0.1).clamp(0.8, 2.0),
                            );
                          },
                        ),
                        Expanded(
                          child: SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: colorScheme.primary,
                              inactiveTrackColor: colorScheme.surfaceContainerHighest,
                              thumbColor: colorScheme.primary,
                              overlayColor: colorScheme.primary.withOpacity(0.1),
                              trackHeight: 8,
                              trackShape: const RoundedRectSliderTrackShape(),
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 10,
                                elevation: 4,
                              ),
                            ),
                            child: Slider(
                              value: scale,
                              min: 0.5,
                              max: 1.5,
                              divisions: 12,
                              onChanged: (value) {
                                context.read<ThemeAndLocalCubit>().changeTextScale(value);
                              },
                            ),
                          ),
                        ),
                        _buildControlButton(
                          icon: Icons.text_increase_rounded,
                          isEnabled: scale < 2.0,
                          colorScheme: colorScheme,
                          onTap: () {
                            context.read<ThemeAndLocalCubit>().changeTextScale(
                              (scale + 0.1).clamp(0.8, 2.0),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          S.of(context).done,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Widget _buildControlButton({
    required IconData icon,
    required bool isEnabled,
    required ColorScheme colorScheme,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isEnabled
              ? colorScheme.primary.withOpacity(0.1)
              : colorScheme.surfaceContainerHighest,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isEnabled ? colorScheme.primary : colorScheme.onSurfaceVariant.withOpacity(0.5),
          size: 24,
        ),
      ),
    );
  }
}