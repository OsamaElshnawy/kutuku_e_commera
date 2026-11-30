import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/features/cart/data/models/cart_item_model.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_event.dart';
import 'package:kutuku_e_commera/features/cart/presentation/manager/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<CartItemModel> _items = [];

  CartBloc() : super(CartInitial()) {
    on<AddToCartEvent>(_onAddToCart);
    on<IncrementQuantityEvent>(_onIncrementQuantity);
    on<DecrementQuantityEvent>(_onDecrementQuantity);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<ClearCartEvent>(_onClearCart);
  }

  void _onAddToCart(AddToCartEvent event, Emitter<CartState> emit) {
    final index = _items.indexWhere(
      (item) => item.product.id == event.product.id,
    );

    if (index != -1) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + event.quantity,
      );
    } else {
      _items.add(
        CartItemModel(product: event.product, quantity: event.quantity),
      );
    }

    emit(CartUpdatedState(List.from(_items)));
  }

  void _onIncrementQuantity(
    IncrementQuantityEvent event,
    Emitter<CartState> emit,
  ) {
    final index = _items.indexWhere(
      (item) => item.product.id == event.productId,
    );

    if (index != -1) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
      emit(CartUpdatedState(List.from(_items)));
    }
  }

  void _onDecrementQuantity(
    DecrementQuantityEvent event,
    Emitter<CartState> emit,
  ) {
    final index = _items.indexWhere(
      (item) => item.product.id == event.productId,
    );

    if (index != -1 && _items[index].quantity > 1) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity - 1,
      );
      emit(CartUpdatedState(List.from(_items)));
    }
  }

  void _onRemoveFromCart(RemoveFromCartEvent event, Emitter<CartState> emit) {
    _items.removeWhere((item) => item.product.id == event.productId);
    emit(CartUpdatedState(List.from(_items)));
  }

  void _onClearCart(ClearCartEvent event, Emitter<CartState> emit) {
    _items.clear();
    emit(CartUpdatedState(List.from(_items)));
  }
}