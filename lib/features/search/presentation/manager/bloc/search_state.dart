import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoadedState extends SearchState {
  final List<ProductModel> results;
  final String query;
  final String? selectedCategory;
  final double minPrice;
  final double maxPrice;

  SearchLoadedState({
    required this.results,
    this.query = '',
    this.selectedCategory,
    this.minPrice = 0,
    this.maxPrice = 1000,
  });
}
