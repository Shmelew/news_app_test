import 'package:realm/realm.dart';

import '../../feature/favorite_news/data/models/news_db_model.dart';

class RealmStorage {
  final _config = Configuration.local([
    NewsDbModel.schema,
  ], shouldDeleteIfMigrationNeeded: true);

  late final _realm = Realm(_config);

  Realm get realm => _realm;
}
