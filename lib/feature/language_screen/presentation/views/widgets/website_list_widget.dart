import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/website_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';

import '../../../data/models/website_model.dart';
import '../../manger/website_cubit.dart';

class WebsitesListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const WebsitesListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<WebsiteCubit, WebsiteState>(
        builder: (context, state) {
          if (state is WebsiteError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<WebsiteCubit>().getWebsites(languageModel.id ?? '');
              },
            );
          }

          final isLoading = state is WebsiteLoading || state is WebsiteInitial;
          final List<WebsiteModel> websites = (state is WebsiteLoaded) ? state.websites : [];

          return Skeletonizer(
            enabled: isLoading,
            child: (websites.isEmpty)?SizedBox.shrink():Column(
              children:[
                SectionHeader(


                  icon:CupertinoIcons.qrcode_viewfinder,
                  title:"QR",
                ),
                SizedBox(
                  height: 160,

                  child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: isLoading ? 0 : websites.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  itemBuilder: (context, index) {
                    final currentWebsite = isLoading
                        ? WebsiteModel(
                      id: index.toString(),
                      languageId: languageModel.id,
                      title: 'جاري التحميل...',
                      description: 'وصف الموقع',
                      url: 'https://flutter.dev',
                    )
                        : websites[index];

                    return SizedBox(
                      width: 150,
                      child: WebsiteWidget(
                        websiteModel: currentWebsite,
                      ),
                    );
                  },
                                  ),
                ),]
            ),
          );
        },
      ),
    );
  }
}