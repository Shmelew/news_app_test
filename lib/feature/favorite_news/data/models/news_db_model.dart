import 'package:realm/realm.dart';

part 'news_db_model.realm.dart';

@RealmModel()
class _NewsDbModel {
  @PrimaryKey()
  late String id;

  late String? author;
  late String? content;
  late String? description;

  late bool? isFavorite;
  late DateTime? publishedAt;
  late String? title;
  late String? url;
  late String? urlToImage;
}
