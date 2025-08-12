import '../../../../core/storage/realm_storage.dart';
import '../../../news/data/models/news_model.dart';
import '../../domain/interface/i_favorite_news_repo.dart';
import '../models/news_db_model.dart';

class FavoriteNewsRepo implements IFavoriteNewsRepo {
  FavoriteNewsRepo({required this.db});

  final RealmStorage db;

  @override
  Future<void> addOrRemoveItem(NewsModel item) async {
    final model =
        db.realm.query<NewsDbModel>(r'url == $0', [item.url]).firstOrNull;
    if (model != null) {
      db.realm.write(() {
        db.realm.delete(model);
      });
    } else {
      item.isFavorite = true;
      final dbModel = item.toDB();
      db.realm.write(() {
        db.realm.add<NewsDbModel>(dbModel);
      });
    }
  }

  @override
  Future<List<NewsModel>> get() async {
    final list = db.realm.all<NewsDbModel>().toList();
    final characterList = <NewsModel>[];
    for (var element in list) {
      characterList.add(NewsModel.fromDB(element));
    }
    return characterList;
  }
}
