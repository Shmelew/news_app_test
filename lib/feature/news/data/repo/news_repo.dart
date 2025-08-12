import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/realm_storage.dart';
import '../../../favorite_news/data/models/news_db_model.dart';
import '../../domain/interface/i_news_repo.dart';
import '../models/news_model.dart';
import '../models/news_resp.dart';

class NewsRepo implements INewsRepo {
  NewsRepo({required this.api, required this.db});

  final DioClient api;
  final RealmStorage db;

  @override
  Future<NewsResp> get(
    int pageNumber,
    int pageSize, [
    String? keywords,
    String? category,
  ]) async {
    final keywordsQuery = keywords != null ? {'q': keywords} : {};
    final categoryQuery = category != null ? {'category': category} : {};
    final response = await api.gateway.get(
      '/top-headlines',
      queryParameters: {
        'language': 'en',
        'page': pageNumber,
        'pageSize': pageSize,
        ...keywordsQuery,
        ...categoryQuery,
      },
    );

    final data = NewsResp.fromJson(response.data);
    data.news?.forEach((item) {
      final model =
          db.realm.query<NewsDbModel>(r'url == $0', [item.url]).firstOrNull;
      item.isFavorite = model != null;
    });

    return data;
  }

  @override
  Future<List<NewsModel>> updateList(List<NewsModel> characters) async {
    characters.forEach((item) {
      final model =
          db.realm.query<NewsDbModel>(r'url == $0', [item.url]).firstOrNull;
      item.isFavorite = model != null;
    });
    return characters;
  }
}
