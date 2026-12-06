import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoriteUpdatedState extends FavoritesState {
  final List<ProductModel> favorites;
  FavoriteUpdatedState(this.favorites);
  bool isFavorite(int productId) =>
      favorites.any((item) => item.id == productId);
}
