import 'package:convey_islam/core/widgets/app_animations.dart';
import 'package:convey_islam/feature/language_screen/data/repos/quotes_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/data/repos/texts_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/quotes_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/texts_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/quotes_list_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/texts_list_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:convey_islam/feature/language_screen/data/repos/galleries_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/data/repos/website_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/data/repos/whatsapp_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/data/repos/youtube_repo_impl.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/audio_language_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/galleries_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/website_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/whatsapp_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/audio_list_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/gallery_list_view.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/language_title_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/main_audio_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/pdfs_list_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/website_list_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/whatsapp_list_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/youtube_list_widget.dart';
import '../../../../const/resource.dart';
import '../../../../generated/l10n.dart';
import '../../../languages/data/models/language_model.dart';
import '../../data/repos/audio_repo_impl.dart';
import '../../data/repos/pdf_repo_impl.dart';
import '../manger/pdf_cubit.dart';
import '../manger/youtube_cubit.dart';

class LanguageScreen extends StatelessWidget {
  final LanguageModel languageModel;

  const LanguageScreen({super.key, required this.languageModel});



  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Stack(
        children:[
          Positioned.fill(
            child: Image.asset(
              Theme.of(context).brightness == Brightness.light?R.assetsImagesAppBackgroundLightJpg:R.assetsImagesAppBackgroundDarkJpg,
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(.5),
            ),
          ),
          SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              LanguageTitleWidget(languageModel: languageModel),

              if (languageModel.mainAudio != null && languageModel.mainAudio!.isNotEmpty)
              MainAudioWidget(languageModel: languageModel),


              BlocProvider<PdfCubit>(
                create: (context) => PdfCubit(pdfRepo: PdfRepoImpl())
                  ..getPdfs(languageModel.id ?? ''),
                child: PdfsListWidget(languageModel: languageModel),
              ),


              BlocProvider<AudioLanguageCubit>(
                create: (context) => AudioLanguageCubit(audioRepo: AudioRepoImpl())
                  ..getAudios(languageModel.id ?? ''),
                child: AudiosListWidget(languageModel: languageModel),
              ),


              BlocProvider<GalleriesCubit>(
                create: (context) => GalleriesCubit(galleriesRepo: GalleriesRepoImpl())
                  ..getGalleries(languageModel.id ?? ''),
                child: GalleriesListWidget(languageModel: languageModel),
              ),

              BlocProvider<QuotesCubit>(
                create: (context) => QuotesCubit(quotesRepo: QuotesRepoImpl())
                  ..getQuotes(languageModel.id ?? ''),
                child: QuotesListWidget(languageModel: languageModel),
              ),

              BlocProvider<TextsCubit>(
                create: (context) => TextsCubit(textsRepo: TextsRepoImpl())
                  ..getTexts(languageModel.id ?? ''),
                child: TextsListWidget(languageModel: languageModel),
              ),


              BlocProvider<WebsiteCubit>(
                create: (context) => WebsiteCubit(websiteRepo: WebsiteRepoImpl())
                  ..getWebsites(languageModel.id ?? ''),
                child: WebsitesListWidget(languageModel: languageModel),
              ),


              BlocProvider<YoutubeCubit>(
                create: (context) => YoutubeCubit(youtubeRepo: YoutubeRepoImpl())
                  ..getYoutube(languageModel.id ?? ''),
                child: YoutubeListWidget(languageModel: languageModel),
              ),

              BlocProvider<WhatsappCubit>(
                create: (context) => WhatsappCubit(whatsappRepo: WhatsappRepoImpl())
                  ..getWhatsapp(languageModel.id ?? ''),
                child: WhatsappListWidget(languageModel: languageModel),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 60)),
            ],
          ),
        ),]
      ),
    );
  }
}