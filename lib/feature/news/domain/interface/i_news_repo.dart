import '../../data/models/news_model.dart';
import '../../data/models/news_resp.dart';

abstract interface class INewsRepo {
  Future<NewsResp> get(
    int pageNumber,
    int pageSize, [
    String? keywords,
    String? category,
  ]);
  Future<List<NewsModel>> updateList(List<NewsModel> characters);
}
