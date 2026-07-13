// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../../core/utils/theme_and_local/theme_and_local_cubit.dart';
// import '../../../../../core/widgets/custom_text_field.dart';
// import '../../../../../generated/l10n.dart';
//
// class AppBarLanguageButton extends StatelessWidget {
//   const AppBarLanguageButton({super.key});
//
//   static const List<Map<String, String>> _languages = [
//     {'code': 'af', 'name': 'Afrikaans'},
//     {'code': 'am', 'name': 'አማርኛ'},
//     {'code': 'ar', 'name': 'العربية'},
//     {'code': 'as', 'name': 'অসমীয়া'},
//     {'code': 'az', 'name': 'Azərbaycanca'},
//     {'code': 'be', 'name': 'Беларуская'},
//     {'code': 'bg', 'name': 'Български'},
//     {'code': 'bn', 'name': 'বাংলা'},
//     {'code': 'bs', 'name': 'Bosanski'},
//     {'code': 'ca', 'name': 'Català'},
//     {'code': 'cs', 'name': 'Čeština'},
//     {'code': 'cy', 'name': 'Cymraeg'},
//     {'code': 'da', 'name': 'Dansk'},
//     {'code': 'de', 'name': 'Deutsch'},
//     {'code': 'el', 'name': 'Ελληνικά'},
//     {'code': 'en', 'name': 'English'},
//     {'code': 'es', 'name': 'Español'},
//     {'code': 'et', 'name': 'Eesti'},
//     {'code': 'eu', 'name': 'Euskara'},
//     {'code': 'fa', 'name': 'فارسی'},
//     {'code': 'fi', 'name': 'Suomi'},
//     {'code': 'fil', 'name': 'Filipino'},
//     {'code': 'fr', 'name': 'Français'},
//     {'code': 'ga', 'name': 'Gaeilge'},
//     {'code': 'gl', 'name': 'Galego'},
//     {'code': 'gu', 'name': 'ગુજરાતી'},
//     {'code': 'he', 'name': 'עברית'},
//     {'code': 'hi', 'name': 'हिन्दी'},
//     {'code': 'hr', 'name': 'Hrvatski'},
//     {'code': 'hu', 'name': 'Magyar'},
//     {'code': 'hy', 'name': 'Հայերեն'},
//     {'code': 'id', 'name': 'Bahasa Indonesia'},
//     {'code': 'is', 'name': 'Íslenska'},
//     {'code': 'it', 'name': 'Italiano'},
//     {'code': 'ja', 'name': '日本語'},
//     {'code': 'ka', 'name': 'ქართული'},
//     {'code': 'kk', 'name': 'Қазақша'},
//     {'code': 'km', 'name': 'ខ្មែរ'},
//     {'code': 'kn', 'name': 'ಕನ್ನಡ'},
//     {'code': 'ko', 'name': '한국어'},
//     {'code': 'ky', 'name': 'Кыргызча'},
//     {'code': 'lo', 'name': 'ລາວ'},
//     {'code': 'lt', 'name': 'Lietuvių'},
//     {'code': 'lv', 'name': 'Latviešu'},
//     {'code': 'mk', 'name': 'Македонски'},
//     {'code': 'ml', 'name': 'മലയാളം'},
//     {'code': 'mn', 'name': 'Монгол'},
//     {'code': 'mr', 'name': 'मराठी'},
//     {'code': 'ms', 'name': 'Bahasa Melayu'},
//     {'code': 'my', 'name': 'မြန်မာ'},
//     {'code': 'ne', 'name': 'नेपाली'},
//     {'code': 'nl', 'name': 'Nederlands'},
//     {'code': 'no', 'name': 'Norsk'},
//     {'code': 'or', 'name': 'ଓଡ଼ିଆ'},
//     {'code': 'pa', 'name': 'ਪੰਜਾਬੀ'},
//     {'code': 'pl', 'name': 'Polski'},
//     {'code': 'ps', 'name': 'پښتو'},
//     {'code': 'pt', 'name': 'Português'},
//     {'code': 'ro', 'name': 'Română'},
//     {'code': 'ru', 'name': 'Русский'},
//     {'code': 'si', 'name': 'සිංහල'},
//     {'code': 'sk', 'name': 'Slovenčina'},
//     {'code': 'sl', 'name': 'Slovenščina'},
//     {'code': 'sq', 'name': 'Shqip'},
//     {'code': 'sr', 'name': 'Српски'},
//     {'code': 'sv', 'name': 'Svenska'},
//     {'code': 'sw', 'name': 'Kiswahili'},
//     {'code': 'ta', 'name': 'தமிழ்'},
//     {'code': 'te', 'name': 'తెలుగు'},
//     {'code': 'th', 'name': 'ไทย'},
//     {'code': 'tk', 'name': 'Türkmençe'},
//     {'code': 'tr', 'name': 'Türkçe'},
//     {'code': 'uk', 'name': 'Українська'},
//     {'code': 'ur', 'name': 'اردو'},
//     {'code': 'uz', 'name': 'Oʻzbekcha'},
//     {'code': 'vi', 'name': 'Tiếng Việt'},
//     {'code': 'zh', 'name': '中文'},
//     {'code': 'zu', 'name': 'IsiZulu'},
//   ];
//
//   String _getShortLanguageName(String code) {
//     return code.toUpperCase();
//   }
//
//   void _showLanguageBottomSheet(
//       BuildContext context,
//       String currentLocale,
//       ) {
//     final searchController = TextEditingController();
//
//     final filteredLanguages = ValueNotifier<List<Map<String, String>>>(
//       List.from(_languages),
//     );
//
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final textTheme = theme.textTheme;
//
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return DraggableScrollableSheet(
//           initialChildSize: 0.6,
//           minChildSize: 0.3,
//           maxChildSize: 0.95,
//           expand: false,
//           builder: (context, scrollController) {
//             return Container(
//               decoration: BoxDecoration(
//                 color: colorScheme.surface,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(24),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     margin: const EdgeInsets.symmetric(
//                       vertical: 12,
//                     ),
//                     height: 5,
//                     width: 48,
//                     decoration: BoxDecoration(
//                       color: colorScheme.onSurfaceVariant.withOpacity(0.3),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       bottom: 12,
//                     ),
//                     child: Text(
//                       S.of(context).selectLanguage,
//                       style: textTheme.titleLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         color: colorScheme.onSurface,
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 8,
//                     ),
//                     child: CustomTextFormField(
//                       controller: searchController,
//                       hintText: S.of(context).searchForLanguage,
//                       prefixIcon: Icons.search,
//                       onChange: (value) {
//                         filteredLanguages.value = _languages.where((lang) {
//                           final query = value.toLowerCase();
//
//                           return lang['name']!.toLowerCase().contains(query) ||
//                               lang['code']!.toLowerCase().contains(query);
//                         }).toList();
//                       },
//                     ),
//                   ),
//                   Divider(
//                     height: 1,
//                     color: colorScheme.outlineVariant.withOpacity(0.5),
//                   ),
//                   Expanded(
//                     child: ValueListenableBuilder<List<Map<String, String>>>(
//                       valueListenable: filteredLanguages,
//                       builder: (
//                           context,
//                           languages,
//                           _,
//                           ) {
//                         if (languages.isEmpty) {
//                           return Center(
//                             child: Text(
//                               S.of(context).tryAgain,
//                               style: textTheme.bodyLarge?.copyWith(
//                                 color: colorScheme.onSurface,
//                               ),
//                             ),
//                           );
//                         }
//
//                         return ListView.builder(
//                           controller: scrollController,
//                           itemCount: languages.length,
//                           padding: const EdgeInsets.symmetric(
//                             vertical: 8,
//                           ),
//                           itemBuilder: (context, index) {
//                             final lang = languages[index];
//
//                             final isSelected = lang['code'] == currentLocale;
//
//                             return Container(
//                               margin: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 4,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: isSelected
//                                     ? colorScheme.primary.withOpacity(0.08)
//                                     : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(
//                                   12,
//                                 ),
//                               ),
//                               child: ListTile(
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(
//                                     12,
//                                   ),
//                                 ),
//                                 title: Text(
//                                   lang['name']!,
//                                   style: textTheme.titleMedium?.copyWith(
//                                     fontWeight: isSelected
//                                         ? FontWeight.bold
//                                         : FontWeight.w500,
//                                     color: isSelected
//                                         ? colorScheme.primary
//                                         : colorScheme.onSurface,
//                                   ),
//                                 ),
//                                 trailing: isSelected
//                                     ? Icon(
//                                   Icons.radio_button_checked,
//                                   color: colorScheme.primary,
//                                 )
//                                     : Icon(
//                                   Icons.radio_button_off,
//                                   color: colorScheme.onSurfaceVariant,
//                                 ),
//                                 onTap: () {
//                                   context
//                                       .read<ThemeAndLocalCubit>()
//                                       .changeLanguage(
//                                     lang['code']!,
//                                   );
//
//                                   Navigator.pop(
//                                     context,
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ),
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
//     final textTheme = theme.textTheme;
//
//     return BlocBuilder<ThemeAndLocalCubit, ThemeAndLocalState>(
//       builder: (context, state) {
//         final currentLocale = state.locale;
//
//         return Center(
//           child: Material(
//             color: colorScheme.onPrimary.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(20),
//             child: InkWell(
//               borderRadius: BorderRadius.circular(20),
//               onTap: () => _showLanguageBottomSheet(context, currentLocale),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       Icons.translate,
//                       color: colorScheme.onPrimary,
//                       size: 18,
//                     ),
//                     const SizedBox(width: 6),
//                     Text(
//                       _getShortLanguageName(currentLocale),
//                       style: textTheme.labelLarge?.copyWith(
//                         color: colorScheme.onPrimary,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(width: 4),
//                     Icon(
//                       Icons.keyboard_arrow_down_rounded,
//                       color: colorScheme.onPrimary,
//                       size: 16,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }