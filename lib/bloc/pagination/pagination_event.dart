abstract class PaginationEvent {}

class PaginationFetching extends PaginationEvent {}

class PaginationRefreshing extends PaginationEvent {}

class PaginationSearch extends PaginationEvent {
  final String query;
  PaginationSearch(this.query);
}
