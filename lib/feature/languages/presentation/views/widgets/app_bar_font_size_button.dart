// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../../core/utils/theme_and_local/theme_and_local_cubit.dart';
//
// class AppBarFontSizeButton extends StatelessWidget {
//   const AppBarFontSizeButton({super.key});
//
//   void _showFontSizeDialog(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final textTheme = theme.textTheme;
//
//     showDialog(
//       context: context,
//       builder: (_) {
//         return BlocBuilder<ThemeAndLocalCubit, ThemeAndLocalState>(
//           builder: (context, state) {
//             final scale = state.textScaleFactor;
//
//             return AlertDialog(
//               backgroundColor: colorScheme.surface,
//               surfaceTintColor: Colors.transparent,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(28),
//               ),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 24,
//                 vertical: 32,
//               ),
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: colorScheme.primaryContainer,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Icons.format_size_rounded,
//                       color: colorScheme.onPrimaryContainer,
//                       size: 32,
//                     ),
//                   ),
//                   const SizedBox(height: 24),
//                   Text(
//                     '${(scale * 100).round()}%',
//                     style: textTheme.headlineMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                       color: colorScheme.onSurface,
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//                   Row(
//                     children: [
//                       IconButton(
//                         icon: Icon(
//                           Icons.text_decrease_rounded,
//                           color: scale > 0.8
//                               ? colorScheme.primary
//                               : colorScheme.onSurface.withOpacity(0.3),
//                           size: 28,
//                         ),
//                         onPressed: scale > 0.8
//                             ? () {
//                           context
//                               .read<ThemeAndLocalCubit>()
//                               .changeTextScale(
//                             (scale - 0.1).clamp(0.8, 2.0),
//                           );
//                         }
//                             : null,
//                       ),
//                       Expanded(
//                         child: SliderTheme(
//                           data: SliderThemeData(
//                             activeTrackColor: colorScheme.primary,
//                             inactiveTrackColor: colorScheme.surfaceContainerHighest,
//                             thumbColor: colorScheme.primary,
//                             overlayColor: colorScheme.primary.withOpacity(0.1),
//                             trackHeight: 6,
//                           ),
//                           child: Slider(
//                             value: scale,
//                             min: 0.8,
//                             max: 2.0,
//                             divisions: 12,
//                             label: '${(scale * 100).round()}%',
//                             onChanged: (value) {
//                               context
//                                   .read<ThemeAndLocalCubit>()
//                                   .changeTextScale(value);
//                             },
//                           ),
//                         ),
//                       ),
//                       IconButton(
//                         icon: Icon(
//                           Icons.text_increase_rounded,
//                           color: scale < 2.0
//                               ? colorScheme.primary
//                               : colorScheme.onSurface.withOpacity(0.3),
//                           size: 28,
//                         ),
//                         onPressed: scale < 2.0
//                             ? () {
//                           context
//                               .read<ThemeAndLocalCubit>()
//                               .changeTextScale(
//                             (scale + 0.1).clamp(0.8, 2.0),
//                           );
//                         }
//                             : null,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//
//     return Material(
//       color: colorScheme.surface.withOpacity(0.15),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//         side: BorderSide(
//           color: colorScheme.surface.withOpacity(0.3),
//           width: 1,
//         ),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: InkWell(
//         onTap: () => _showFontSizeDialog(context),
//         highlightColor: colorScheme.surface.withOpacity(0.1),
//         splashColor: colorScheme.surface.withOpacity(0.2),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 14,
//             vertical: 8,
//           ),
//           child: Icon(
//             Icons.format_size_rounded,
//             color: colorScheme.onPrimary,
//             size: 20,
//           ),
//         ),
//       ),
//     );
//   }
// }