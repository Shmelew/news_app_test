import 'package:uuid/uuid.dart';

import '../../../favorite_news/data/models/news_db_model.dart';

class NewsModel {
  NewsModel({
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.source,
    this.isFavorite = false,
  });

  factory NewsModel.fromDB(NewsDbModel model) {
    return NewsModel(
      author: model.author,
      title: model.title,
      description: model.description,
      url: model.url,
      urlToImage: model.urlToImage,
      publishedAt: model.publishedAt,
      content: model.content,
      isFavorite: model.isFavorite ?? false,
    );
  }

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      author: json['author'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt:
          json['publishedAt'] != null
              ? DateTime.tryParse(json['publishedAt'])
              : null,
      content: json['content'],
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
    );
  }

  final String? author;
  final String? content;
  final String? description;
  bool isFavorite;
  final DateTime? publishedAt;
  final Source? source;
  final String? title;
  final String? url;
  final String? urlToImage;

  NewsDbModel toDB() {
    return NewsDbModel(
      Uuid().v4().toString(),
      author: author,
      title: title,
      description: description,
      url: url,
      urlToImage: urlToImage,
      publishedAt: publishedAt,
      content: content,
      isFavorite: isFavorite,
    );
  }
}

class Source {
  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(id: json['id'], name: json['name']);
  }

  final String? id;
  final String? name;
}
