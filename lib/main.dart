// import 'dart:io';
import 'package:convey_islam/feature/language_screen/data/repos/pdf_repo_impl.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/cupertino.dart' show CupertinoApp, CupertinoThemeData;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:toastification/toastification.dart';

import 'core/utils/audio_state/audio_cubit.dart';
import 'core/utils/theme_and_local/app_themes.dart';
import 'core/utils/theme_and_local/theme_and_local_cubit.dart';
import 'feature/language_screen/presentation/manger/pdf_cubit.dart';
import 'feature/languages/data/repos/lang_repo_impl.dart';
import 'feature/languages/presentation/manger/lang_cubit.dart';
import 'feature/splash_screen/presentation/views/splash_screen.dart';
import 'generated/l10n.dart';

final AudioPlayer audioPlayer = AudioPlayer();

const List<Locale> supportedLocales = [
  Locale('af'),
  Locale('am'),
  Locale('ar'),
  Locale('as'),
  Locale('az'),
  Locale('be'),
  Locale('bg'),
  Locale('bn'),
  Locale('bs'),
  Locale('ca'),
  Locale('cs'),
  Locale('cy'),
  Locale('da'),
  Locale('de'),
  Locale('el'),
  Locale('en'),
  Locale('es'),
  Locale('et'),
  Locale('eu'),
  Locale('fa'),
  Locale('fi'),
  Locale('fil'),
  Locale('fr'),
  Locale('ga'),
  Locale('gl'),
  Locale('gu'),
  Locale('he'),
  Locale('hi'),
  Locale('hr'),
  Locale('hu'),
  Locale('hy'),
  Locale('id'),
  Locale('is'),
  Locale('it'),
  Locale('ja'),
  Locale('ka'),
  Locale('kk'),
  Locale('km'),
  Locale('kn'),
  Locale('ko'),
  Locale('ky'),
  Locale('lo'),
  Locale('lt'),
  Locale('lv'),
  Locale('mk'),
  Locale('ml'),
  Locale('mn'),
  Locale('mr'),
  Locale('ms'),
  Locale('my'),
  Locale('ne'),
  Locale('nl'),
  Locale('no'),
  Locale('or'),
  Locale('pa'),
  Locale('pl'),
  Locale('ps'),
  Locale('pt'),
  Locale('ro'),
  Locale('ru'),
  Locale('si'),
  Locale('sk'),
  Locale('sl'),
  Locale('sq'),
  Locale('sr'),
  Locale('sv'),
  Locale('sw'),
  Locale('ta'),
  Locale('te'),
  Locale('th'),
  Locale('tk'),
  Locale('tr'),
  Locale('uk'),
  Locale('ur'),
  Locale('uz'),
  Locale('vi'),
  Locale('zh'),
  Locale('zu'),
];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.convey_islam.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: false,
  );
  await Supabase.initialize(
    url: "https://eqwcqopxhkvgiimgjytx.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVxd2Nxb3B4aGt2Z2lpbWdqeXR4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODI4MzIzNDEsImV4cCI6MjA5ODQwODM0MX0.LqyWMhS-zG4togoWw6XSz7MZVnWUGic6MyfJNP6mMTo",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeAndLocalCubit()..loadPreferences()),
        BlocProvider(create: (_) => AudioCubit(audioPlayer)),
        BlocProvider(
          create: (context) =>
              LangCubit(langRepo: LangRepoImpl())..getLanguages(),
        ),
      ],
      child: BlocBuilder<ThemeAndLocalCubit, ThemeAndLocalState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Convey Islam',
            locale: Locale(state.locale),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: supportedLocales,
            theme:
                AppThemes.lightThemes[state.theme] ??
                AppThemes.lightThemes['blue']!,
            darkTheme:
                AppThemes.darkThemes[state.theme] ??
                AppThemes.darkThemes['blue']!,
            themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const SplashScreen(),
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(state.textScaleFactor),
                ),
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
