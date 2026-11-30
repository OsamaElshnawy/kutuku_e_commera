import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

abstract class CartEvent {}

class AddToCartEvent extends CartEvent {
  final ProductModel product;
  final int quantity;

  AddToCartEvent({required this.product, this.quantity = 1});
}

class IncrementQuantityEvent extends CartEvent {
  final int productId;

  IncrementQuantityEvent(this.productId);
}

class DecrementQuantityEvent extends CartEvent {
  final int productId;

  DecrementQuantityEvent(this.productId);
}

class RemoveFromCartEvent extends CartEvent {
  final int productId;
  RemoveFromCartEvent(this.productId);
}

class ClearCartEvent extends CartEvent {}
