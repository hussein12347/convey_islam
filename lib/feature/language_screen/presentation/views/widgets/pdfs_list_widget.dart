import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/language_screen/data/models/pdf_model.dart';
import 'package:convey_islam/feature/language_screen/presentation/manger/pdf_cubit.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/pdf_widget.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../generated/l10n.dart';

class PdfsListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const PdfsListWidget({super.key, required this.languageModel});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<PdfCubit, PdfState>(
        builder: (context, state) {
          if (state is PdfError) {
            return NoInternetWidget(
              onRetry: () {
                context.read<PdfCubit>().getPdfs(languageModel.id ?? '');
              },
            );
          }

          // Determine loading state
          final isLoading = state is PdfLoading || state is PdfInitial;

          // Extract real data if loaded safely
          final List<PdfModel> pdfs = (state is PdfLoaded) ? state.pdfs : [];

          return Skeletonizer(
            enabled: isLoading,
            child:(pdfs.isEmpty)?SizedBox.fromSize(): Column(
              children: [

               SectionHeader(
                  icon:CupertinoIcons.book_fill,
                  title:S.of(context).booksToReadInApp,
                ),
                SizedBox(
                  height: 200,

                  child: ListView.builder(
                  // Use a fixed count for the skeleton layout, and real count for loaded data
                  itemCount: isLoading ? 5 : pdfs.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    // Provide dummy data when loading, actual data when loaded
                    final currentPdf = isLoading
                        ? PdfModel(
                            id: index.toString(),
                            languageId: languageModel.id,
                            title: 'Skeleton Title $index',
                            description: 'Skeleton Description $index',
                            imageUrl: languageModel.imgUrl,
                            url: 'dummy_url',
                          )
                        : pdfs[index];

                    return SizedBox(
                      width: 205,
                      child: PdfWidget(pdfModel: currentPdf),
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
