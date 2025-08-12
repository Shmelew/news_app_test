import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_di.dart';
import '../../../news/domain/entity/news_entity.dart';
import '../../../widgets/error_widget.dart';
import '../../../widgets/loading_widget.dart';
import '../../domain/entity/favorite_news_entity.dart';

class FavoriteNewsBuilder extends StatelessWidget {
  const FavoriteNewsBuilder({super.key, required this.builder});

  final Widget Function(FavoriteNewsData state) builder;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer(
      bloc: AppDi.get<FavoriteNewsEntity>(),
      builder: (context, state) {
        if (state is FavoriteNewsIntl) {
          return const SizedBox.shrink();
        }
        if (state is FavoriteNewsLoading) {
          return Center(child: AppLoaderWidget());
        }
        if (state is FavoriteNewsError) {
          return Center(
            child: AppErrorWidget(
              onPressed:
                  () => AppDi.get<FavoriteNewsEntity>().add(GetFavorites()),
            ),
          );
        }
        if (state is FavoriteNewsData) {
          return builder(state);
        }
        return const SizedBox.shrink();
      },
      listener: (context, state) {
        if (state is FavoriteNewsData) {
          AppDi.get<NewsEntity>().add(UpdateList());
        }
      },
    );
  }
}
