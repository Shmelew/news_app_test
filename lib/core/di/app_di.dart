import 'package:get_it/get_it.dart';

import '../../feature/favorite_news/data/repo/favorite_news_repo.dart';
import '../../feature/favorite_news/domain/entity/favorite_news_entity.dart';
import '../../feature/news/data/repo/news_repo.dart';
import '../../feature/news/domain/entity/news_entity.dart';
import '../network/dio_client.dart';
import '../storage/realm_storage.dart';

class AppDi {
  static GetIt get = GetIt.asNewInstance();

  static void register() {
    get.registerSingleton<DioClient>(DioClient());
    get.registerSingleton<RealmStorage>(RealmStorage());
    get.registerLazySingleton(
      () => NewsEntity(repo: NewsRepo(api: get(), db: get()))..add(FetchData()),
    );
    get.registerLazySingleton(
      () =>
          FavoriteNewsEntity(repo: FavoriteNewsRepo(db: get()))
            ..add(GetFavorites()),
    );
  }
}
