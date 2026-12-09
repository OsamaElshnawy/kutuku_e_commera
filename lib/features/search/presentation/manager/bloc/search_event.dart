abstract class SearchEvent {}

class SearchQueryChangedEvent extends SearchEvent {
  final String query;

  SearchQueryChangedEvent(this.query);
}

class ApplyFiltersEvent extends SearchEvent {
  final String? category;
  final double? minPrice;
  final double? maxPrice;

  ApplyFiltersEvent({this.category, this.minPrice, this.maxPrice});
}

class ResetFiltersEvent extends SearchEvent {}
