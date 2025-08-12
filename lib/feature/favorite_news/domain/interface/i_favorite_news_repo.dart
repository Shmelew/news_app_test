import '../../../news/data/models/news_model.dart';

abstract interface class IFavoriteNewsRepo {
  Future<List<NewsModel>> get();
  Future<void> addOrRemoveItem(NewsModel item);
}
