import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/language_screen/data/models/pdf_model.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/pdf_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/pdf_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../generated/l10n.dart';

class PdfsListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const PdfsListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<PdfCubit, PdfState>(
        builder: (context, state) {
          if (state is PdfError) {
            return Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.book_fill,
                  title: S.of(context).booksToReadInApp,
                ),
                NoInternetWidget(
                  onRetry: () {
                    context.read<PdfCubit>().getPdfs(
                      languageModel.id ?? '',
                    );
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is PdfLoading || state is PdfInitial;

          final List<PdfModel> pdfs =
          state is PdfLoaded ? state.pdfs : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.book_fill,
                  title: S.of(context).booksToReadInApp,
                ),

                if (isLoading)
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: 5,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final currentPdf = PdfModel(
                          id: index.toString(),
                          languageId: languageModel.id,
                          title: 'Skeleton Title $index',
                          description: 'Skeleton Description $index',
                          imageUrl: languageModel.imgUrl,
                          url: 'dummy_url',
                        );

                        return SizedBox(
                          width: 205,
                          child: PdfWidget(
                            pdfModel: currentPdf,
                          ),
                        );
                      },
                    ),
                  )
                else if (pdfs.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 28,
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.doc_text,
                            size: 62,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant
                                .withOpacity(0.22),
                          ),
                          Transform.rotate(
                            angle: -0.65,
                            child: Container(
                              width: 76,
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
                    height: 200,
                    child: ListView.builder(
                      itemCount: pdfs.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 205,
                          child: PdfWidget(
                            pdfModel: pdfs[index],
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
