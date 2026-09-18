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

  const WebsitesListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<WebsiteCubit, WebsiteState>(
        builder: (context, state) {
          if (state is WebsiteError) {
            return Column(
              children: [
                const SectionHeader(
                  icon: CupertinoIcons.qrcode_viewfinder,
                  title: 'QR',
                ),
                NoInternetWidget(
                  onRetry: () {
                    context
                        .read<WebsiteCubit>()
                        .getWebsites(languageModel.id ?? '');
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is WebsiteLoading || state is WebsiteInitial;

          final List<WebsiteModel> websites =
          state is WebsiteLoaded ? state.websites : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                const SectionHeader(
                  icon: CupertinoIcons.qrcode_viewfinder,
                  title: 'QR',
                ),
                if (isLoading)
                  SizedBox(
                    height: 160,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final currentWebsite = WebsiteModel(
                          id: 'dummy_website_$index',
                          languageId: languageModel.id,
                          title: 'جاري التحميل...',
                          description: 'وصف الموقع',
                          url: 'https://flutter.dev',
                        );

                        return SizedBox(
                          width: 150,
                          child: WebsiteWidget(
                            websiteModel: currentWebsite,
                          ),
                        );
                      },
                    ),
                  )
                else if (websites.isEmpty)
                  SizedBox(
                    height: 120,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            CupertinoIcons.qrcode,
                            size: 64,
                          ),
                          Transform.rotate(
                            angle: -0.65,
                            child: Container(
                              width: 78,
                              height: 5,
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .error
                                    .withOpacity(0.75),
                                borderRadius:
                                BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 160,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: websites.length,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 150,
                          child: WebsiteWidget(
                            websiteModel: websites[index],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}