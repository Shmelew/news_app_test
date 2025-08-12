import '../../../news/data/models/news_model.dart';

sealed class FavoriteNewsStates {}

class FavoriteNewsIntl extends FavoriteNewsStates {}

class FavoriteNewsLoading extends FavoriteNewsStates {}

class FavoriteNewsError extends FavoriteNewsStates {
  FavoriteNewsError({this.error});

  final Object? error;
}

class FavoriteNewsData extends FavoriteNewsStates {
  FavoriteNewsData({this.data});

  final List<NewsModel>? data;
}
