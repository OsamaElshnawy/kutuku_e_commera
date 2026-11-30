import 'package:kutuku_e_commera/features/cart/data/models/cart_item_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdatedState extends CartState {
  final List<CartItemModel> items;
  CartUpdatedState(this.items);
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get shipping => items.isEmpty ? 0.0 : 25;
  double get total => subtotal + shipping;
  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);
}
