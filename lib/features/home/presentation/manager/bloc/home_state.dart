import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<ProductModel> products;
  final List<String> categories;
  HomeSuccessState({required this.products, required this.categories});
}

class HomeErrorState extends HomeState {
  final String message;

  HomeErrorState(this.message);
}
