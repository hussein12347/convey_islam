import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/theme_and_local/theme_and_local_cubit.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../../../../generated/l10n.dart';

class LanguageBottomSheet {
    static const List<Map<String, String>> _languages = [
    {'code': 'af', 'name': 'Afrikaans'},
    {'code': 'am', 'name': 'አማርኛ'},
    {'code': 'ar', 'name': 'العربية'},
    {'code': 'as', 'name': 'অসমীয়া'},
    {'code': 'az', 'name': 'Azərbaycanca'},
    {'code': 'be', 'name': 'Беларуская'},
    {'code': 'bg', 'name': 'Български'},
    {'code': 'bn', 'name': 'বাংলা'},
    {'code': 'bs', 'name': 'Bosanski'},
    {'code': 'ca', 'name': 'Català'},
    {'code': 'cs', 'name': 'Čeština'},
    {'code': 'cy', 'name': 'Cymraeg'},
    {'code': 'da', 'name': 'Dansk'},
    {'code': 'de', 'name': 'Deutsch'},
    {'code': 'el', 'name': 'Ελληνικά'},
    {'code': 'en', 'name': 'English'},
    {'code': 'es', 'name': 'Español'},
    {'code': 'et', 'name': 'Eesti'},
    {'code': 'eu', 'name': 'Euskara'},
    {'code': 'fa', 'name': 'فارسی'},
    {'code': 'fi', 'name': 'Suomi'},
    {'code': 'fil', 'name': 'Filipino'},
    {'code': 'fr', 'name': 'Français'},
    {'code': 'ga', 'name': 'Gaeilge'},
    {'code': 'gl', 'name': 'Galego'},
    {'code': 'gu', 'name': 'ગુજરાતી'},
    {'code': 'he', 'name': 'עברית'},
    {'code': 'hi', 'name': 'हिन्दी'},
    {'code': 'hr', 'name': 'Hrvatski'},
    {'code': 'hu', 'name': 'Magyar'},
    {'code': 'hy', 'name': 'Հայերեն'},
    {'code': 'id', 'name': 'Bahasa Indonesia'},
    {'code': 'is', 'name': 'Íslenska'},
    {'code': 'it', 'name': 'Italiano'},
    {'code': 'ja', 'name': '日本語'},
    {'code': 'ka', 'name': 'ქართული'},
    {'code': 'kk', 'name': 'Қазақша'},
    {'code': 'km', 'name': 'ខ្មែរ'},
    {'code': 'kn', 'name': 'ಕನ್ನಡ'},
    {'code': 'ko', 'name': '한국어'},
    {'code': 'ky', 'name': 'Кыргызча'},
    {'code': 'lo', 'name': 'ລາວ'},
    {'code': 'lt', 'name': 'Lietuvių'},
    {'code': 'lv', 'name': 'Latviešu'},
    {'code': 'mk', 'name': 'Македонски'},
    {'code': 'ml', 'name': 'മലയാളം'},
    {'code': 'mn', 'name': 'Монгол'},
    {'code': 'mr', 'name': 'मराठी'},
    {'code': 'ms', 'name': 'Bahasa Melayu'},
    {'code': 'my', 'name': 'မြန်မာ'},
    {'code': 'ne', 'name': 'नेपाली'},
    {'code': 'nl', 'name': 'Nederlands'},
    {'code': 'no', 'name': 'Norsk'},
    {'code': 'or', 'name': 'ଓଡ଼ିଆ'},
    {'code': 'pa', 'name': 'ਪੰਜਾਬੀ'},
    {'code': 'pl', 'name': 'Polski'},
    {'code': 'ps', 'name': 'پښتو'},
    {'code': 'pt', 'name': 'Português'},
    {'code': 'ro', 'name': 'Română'},
    {'code': 'ru', 'name': 'Русский'},
    {'code': 'si', 'name': 'සිංහල'},
    {'code': 'sk', 'name': 'Slovenčina'},
    {'code': 'sl', 'name': 'Slovenščina'},
    {'code': 'sq', 'name': 'Shqip'},
    {'code': 'sr', 'name': 'Српски'},
    {'code': 'sv', 'name': 'Svenska'},
    {'code': 'sw', 'name': 'Kiswahili'},
    {'code': 'ta', 'name': 'தமிழ்'},
    {'code': 'te', 'name': 'తెలుగు'},
    {'code': 'th', 'name': 'ไทย'},
    {'code': 'tk', 'name': 'Türkmençe'},
    {'code': 'tr', 'name': 'Türkçe'},
    {'code': 'uk', 'name': 'Українська'},
    {'code': 'ur', 'name': 'اردو'},
    {'code': 'uz', 'name': 'Oʻzbekcha'},
    {'code': 'vi', 'name': 'Tiếng Việt'},
    {'code': 'zh', 'name': '中文'},
    {'code': 'zu', 'name': 'IsiZulu'},
  ];
  static void show(BuildContext context, String currentLocale) {
    final searchController = TextEditingController();
    final filteredLanguages = ValueNotifier<List<Map<String, String>>>(
      List.from(_languages),
    );
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      builder: (_) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.translate_rounded,
                            color: Colors.blueAccent,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          S.of(context).selectLanguage,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: CustomTextFormField(
                      controller: searchController,
                      hintText: S.of(context).searchForLanguage,
                      prefixIcon: Icons.search_rounded,
                      onChange: (value) {
                        filteredLanguages.value = _languages.where((lang) {
                          final query = value.toLowerCase();
                          return lang['name']!.toLowerCase().contains(query) ||
                              lang['code']!.toLowerCase().contains(query);
                        }).toList();
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(
                    height: 1,
                    color: colorScheme.outlineVariant.withOpacity(0.3),
                  ),
                  Expanded(
                    child: ValueListenableBuilder<List<Map<String, String>>>(
                      valueListenable: filteredLanguages,
                      builder: (context, languages, _) {
                        if (languages.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.search_off_rounded,
                                  size: 64,
                                  color: colorScheme.onSurfaceVariant.withOpacity(0.5),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  S.of(context).tryAgain,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return ListView.builder(
                          controller: scrollController,
                          itemCount: languages.length,
                          padding: const EdgeInsets.only(top: 8, bottom: 24),
                          physics: const BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            final lang = languages[index];
                            final isSelected = lang['code'] == currentLocale;

                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              child: Material(
                                color: isSelected
                                    ? colorScheme.primary.withOpacity(0.1)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(16),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: () {
                                    context
                                        .read<ThemeAndLocalCubit>()
                                        .changeLanguage(lang['code']!);
                                    Navigator.pop(context);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          lang['name']!,
                                          style: textTheme.titleMedium?.copyWith(
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.w500,
                                            color: isSelected
                                                ? colorScheme.primary
                                                : colorScheme.onSurface,
                                          ),
                                        ),
                                        if (isSelected)
                                          Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: colorScheme.primary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.check_rounded,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}