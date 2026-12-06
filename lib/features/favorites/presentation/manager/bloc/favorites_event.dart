import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

abstract class FavoritesEvent {}

class ToggleFavoriteEvent extends FavoritesEvent {
  final ProductModel product;
  ToggleFavoriteEvent(this.product);
}

class RemoveFavoriteEvent extends FavoritesEvent {
  final int productId;
  RemoveFavoriteEvent(this.productId);
}

class ClearFavoritesEvent extends FavoritesEvent {}
