import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../interface/i_news_repo.dart';
import 'events.dart';
import 'states.dart';

export 'events.dart';
export 'states.dart';

class NewsEntity extends Bloc<NewsEvents, NewsStates> {
  NewsEntity({required this.repo}) : super(NewsIntl()) {
    on<FetchData>(_fetch);
    on<NextPage>(_next);
    on<UpdateList>(_update);
  }

  String? category;
  int currentPage = 1;
  String? keywords;
  int pageSize = 10;
  final INewsRepo repo;

  Future<void> _fetch(FetchData event, Emitter<NewsStates> emit) async {
    try {
      emit(NewsLoading());
      currentPage = 1;
      keywords = event.keywords;
      category = event.category;
      final data = await repo.get(currentPage, pageSize, keywords, category);
      emit(NewsData(data: data));
    } catch (error) {
      emit(NewsError(error: error));
      debugPrint(error.toString());
    }
  }

  Future<void> _next(NextPage event, Emitter<NewsStates> emit) async {
    if (state is! NewsData) return;
    final current = state as NewsData;
    if (current.isLoading) return;
    if ((current.data?.totalResults ?? 0) < pageSize * currentPage) return;
    try {
      emit(current.copyWith(isLoading: true));
      currentPage++;
      final data = await repo.get(currentPage, pageSize, keywords, category);

      emit(
        current.copyWith(
          isLoading: false,
          data: data.copyWith(
            news: [...current.data?.news ?? [], ...data.news ?? []],
          ),
        ),
      );
    } catch (error) {
      debugPrint(error.toString());
      emit(current.copyWith(isLoading: false, error: error));
    }
  }

  Future<void> _update(UpdateList event, Emitter<NewsStates> emit) async {
    if (state is! NewsData) return;
    final current = state as NewsData;
    try {
      emit(current.copyWith(isLoading: true));
      final news = await repo.updateList(current.data?.news ?? []);
      emit(current.copyWith(data: current.data?.copyWith(news: news)));
    } catch (error) {
      debugPrint(error.toString());
      emit(NewsError(error: error));
    }
  }
}
