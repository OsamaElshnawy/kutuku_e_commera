import 'package:bloc/bloc.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_event.dart';
import 'package:kutuku_e_commera/features/favorites/presentation/manager/bloc/favorites_state.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final List<ProductModel> _favorites = [];
  FavoritesBloc() : super(FavoritesInitial()) {
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
    on<ClearFavoritesEvent>(_onClearFavorites);
  }
  void _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) {
    final exists = _favorites.any((item) => item.id == event.product.id);
    if (exists) {
      _favorites.removeWhere((item) => item.id == event.product.id);
    } else {
      _favorites.add(event.product);
    }
    _emitFavorites(emit);
  }

  void _onRemoveFavorite(
    RemoveFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) {
    _favorites.removeWhere((item) => item.id == event.productId);
    _emitFavorites(emit);
  }

  void _onClearFavorites(
    ClearFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) {
    _favorites.clear();
    _emitFavorites(emit);
  }

  void _emitFavorites(Emitter<FavoritesState> emit) {
    emit(FavoriteUpdatedState(List.from(_favorites)));
  }
}
