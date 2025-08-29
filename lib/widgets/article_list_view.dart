import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../manager/news_cubit.dart';
import '../manager/news_state.dart';
import 'article_item.dart';

class ArticleListView extends StatelessWidget {
  const ArticleListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsCubit, NewsState>(
      builder: (context, state) {
        if (state is SuccessState) {
          final articles = state.articles; // List<Article>
          return SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => ArticleItem(article: articles[index]),
              childCount: articles.length,
            ),
          );
        } else if (state is ErrorState) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: Text("Error loading news")),
            ),
          );
        } else {
          // Loading or initial
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }
      },
    );
  }
}
