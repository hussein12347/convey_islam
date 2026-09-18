import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:convey_islam/core/widgets/no_internet_widget.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';
import 'package:convey_islam/feature/language_screen/presentation/views/widgets/section_header.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/models/quote_model.dart';
import '../../manger/quotes_cubit.dart';
import 'quote_widget.dart';

class QuotesListWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const QuotesListWidget({
    super.key,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<QuotesCubit, QuotesState>(
        builder: (context, state) {
          if (state is QuotesError) {
            return Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.quote_bubble_fill,
                  title: S.of(context).motivationalWords,
                ),
                NoInternetWidget(
                  onRetry: () {
                    context
                        .read<QuotesCubit>()
                        .getQuotes(languageModel.id ?? '');
                  },
                ),
              ],
            );
          }

          final isLoading =
              state is QuotesLoading || state is QuotesInitial;

          final List<QuoteModel> quotes =
          state is QuotesLoaded ? state.quotes : [];

          return Skeletonizer(
            enabled: isLoading,
            child: Column(
              children: [
                SectionHeader(
                  icon: CupertinoIcons.quote_bubble_fill,
                  title: S.of(context).motivationalWords,
                ),

                if (isLoading)
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        final currentQuote = QuoteModel(
                          id: 'dummy_quote_id_$index',
                          languageId: languageModel.id,
                          quote:
                          'هذا نص تجريبي لاقتباس جميل ومزخرف لعرضه أثناء التحميل',
                        );

                        return SizedBox(
                          width: 300,
                          child: QuoteWidget(
                            quoteModel: currentQuote,
                          ),
                        );
                      },
                    ),
                  )
                else if (quotes.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 28,
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            CupertinoIcons.quote_bubble,
                            size: 64,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant
                                .withOpacity(0.22),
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
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: quotes.length,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 300,
                          child: QuoteWidget(
                            quoteModel: quotes[index],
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
