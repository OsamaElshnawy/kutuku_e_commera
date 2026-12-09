import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kutuku_e_commera/features/home/data/models/product_model.dart';
import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_event.dart';
import 'package:kutuku_e_commera/features/search/presentation/manager/bloc/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final List<ProductModel> allProducts;
  String _query = '';
  String? _selectedCategory;
  double _minPrice = 0;
  double _maxPrice = 1000;

  SearchBloc({required this.allProducts})
    : super(SearchLoadedState(results: allProducts)) {
    on<SearchQueryChangedEvent>(_onQueryChanged);
    on<ApplyFiltersEvent>(_onApplyFilters);
    on<ResetFiltersEvent>(_onResetFilters);
  }
  void _onQueryChanged(
    SearchQueryChangedEvent event,
    Emitter<SearchState> emit,
  ) {
    _query = event.query;
    _applyAllFilters(emit);
  }

  void _onApplyFilters(ApplyFiltersEvent event, Emitter<SearchState> emit) {
    _selectedCategory = event.category;
    _minPrice = event.minPrice ?? 0;
    _maxPrice = event.maxPrice ?? 1000;
    _applyAllFilters(emit);
  }

  void _onResetFilters(ResetFiltersEvent event, Emitter<SearchState> emit) {
    _query = '';
    _selectedCategory = null;
    _minPrice = 0;
    _maxPrice = 1000;
    _applyAllFilters(emit);
  }

  void _applyAllFilters(Emitter<SearchState> emit) {
    final filtered = allProducts.where((product) {
      final q = _query.trim().toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          product.title.toLowerCase().contains(q) ||
          product.description.toLowerCase().contains(q);
      final matchesCategory =
          _selectedCategory == null ||
          _selectedCategory == 'All' ||
          product.category.toLowerCase() == _selectedCategory!.toLowerCase();
      final matchesPrice =
          product.price >= _minPrice && product.price <= _maxPrice;

      return matchesQuery && matchesCategory && matchesPrice;
    }).toList();

    emit(
      SearchLoadedState(
        results: filtered,
        query: _query,
        selectedCategory: _selectedCategory,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
      ),
    );
  }
}
