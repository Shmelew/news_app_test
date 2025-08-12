import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../news/presentation/widgets/news_card.dart';
import 'widgets/favorite_news_builder.dart';

class FavoriteNewsScreen extends StatefulWidget {
  const FavoriteNewsScreen({super.key});

  @override
  State<FavoriteNewsScreen> createState() => _FavoriteNewsScreenState();
}

class _FavoriteNewsScreenState extends State<FavoriteNewsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.background,
      body: SafeArea(
        child: FavoriteNewsBuilder(
          builder:
              (state) => ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 19,
                  vertical: 40,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap:
                        () => context.pushNamed(
                          '/detail',
                          extra: state.data![index],
                        ),
                    child: NewsCard(item: state.data![index]),
                  );
                },
                separatorBuilder:
                    (context, index) => const SizedBox(height: 16),
                itemCount: state.data?.length ?? 0,
              ),
        ),
      ),
    );
  }
}
