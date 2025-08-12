import '../../../news/data/models/news_model.dart';

sealed class FavoriteNewsEvents {}

class GetFavorites extends FavoriteNewsEvents {}

class ToggleButton extends FavoriteNewsEvents {
  ToggleButton({required this.item});

  final NewsModel item;
}
