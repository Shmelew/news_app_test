import '../../data/models/news_resp.dart';

sealed class NewsStates {}

class NewsIntl extends NewsStates {}

class NewsLoading extends NewsStates {}

class NewsError extends NewsStates {
  NewsError({this.error});

  final Object? error;
}

class NewsData extends NewsStates {
  NewsData({this.data, this.error, this.isLoading = false});

  final NewsResp? data;
  final Object? error;
  final bool isLoading;

  NewsData copyWith({NewsResp? data, Object? error, bool? isLoading}) {
    return NewsData(
      data: data ?? this.data,
      error: error ?? this.error,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
