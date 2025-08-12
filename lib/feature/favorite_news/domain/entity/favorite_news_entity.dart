import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../interface/i_favorite_news_repo.dart';
import 'events.dart';
import 'states.dart';

export 'events.dart';
export 'states.dart';

class FavoriteNewsEntity extends Bloc<FavoriteNewsEvents, FavoriteNewsStates> {
  FavoriteNewsEntity({required this.repo}) : super(FavoriteNewsIntl()) {
    on<GetFavorites>(_get);
    on<ToggleButton>(_toggle);
  }

  final IFavoriteNewsRepo repo;

  Future<void> _get(
    GetFavorites event,
    Emitter<FavoriteNewsStates> emit,
  ) async {
    try {
      emit(FavoriteNewsLoading());
      final data = await repo.get();
      emit(FavoriteNewsData(data: data));
    } catch (error) {
      debugPrint(error.toString());
      emit(FavoriteNewsError(error: error));
    }
  }

  Future<void> _toggle(
    ToggleButton event,
    Emitter<FavoriteNewsStates> emit,
  ) async {
    try {
      await repo.addOrRemoveItem(event.item);
      add(GetFavorites());
    } catch (error) {
      debugPrint(error.toString());
      emit(FavoriteNewsError(error: error));
    }
  }
}
