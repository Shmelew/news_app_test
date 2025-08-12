import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/app_di.dart';
import '../../../widgets/banners/app_material_banners.dart';
import '../../../widgets/error_widget.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/paginator.dart';
import '../../domain/entity/news_entity.dart';

class NewsBuilder extends StatelessWidget {
  const NewsBuilder({super.key, required this.builder, required this.onError});

  final Widget Function(NewsData state) builder;
  final Function() onError;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer(
      bloc: AppDi.get<NewsEntity>(),
      builder: (context, state) {
        if (state is NewsIntl) {
          return const SizedBox.shrink();
        }
        if (state is NewsLoading) {
          return Center(child: AppLoaderWidget());
        }
        if (state is NewsError) {
          return Center(child: AppErrorWidget(onPressed: onError));
        }
        if (state is NewsData) {
          return AppPaginator(
            onNext: () {
              AppDi.get<NewsEntity>().add(NextPage());
            },
            isLoading: state.isLoading,
            child: builder(state),
          );
        }
        return const SizedBox.shrink();
      },
      listener: (context, state) {
        if (state is NewsData) {
          if (state.error != null) {
            AppBanner.showErrorShack(context, 'Someting went wrong');
          }
        }
      },
    );
  }
}
