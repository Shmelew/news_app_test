import 'news_model.dart';

class NewsResp {
  NewsResp({this.totalResults, required this.news});

  factory NewsResp.fromJson(Map<String, dynamic> json) {
    return NewsResp(
      totalResults: json['totalResults'],
      news:
          json['articles'] != null
              ? List<NewsModel>.from(
                json['articles']?.map((x) => NewsModel.fromJson(x)),
              )
              : null,
    );
  }

  final List<NewsModel>? news;
  final int? totalResults;

  NewsResp copyWith({int? totalResults, List<NewsModel>? news}) {
    return NewsResp(
      totalResults: totalResults ?? this.totalResults,
      news: news ?? this.news,
    );
  }
}
