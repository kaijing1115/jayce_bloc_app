import 'package:equatable/equatable.dart';
import 'package:jayce_app/data/enums/pagination_status_enum.dart';

class PaginationState<T> extends Equatable{
  final PaginationStatus status;
  final List<T> items;
  final bool lastPage;
  final String? error;

  const PaginationState({
    this.status = PaginationStatus.init,
    this.items = const [],
    this.lastPage = false,
    this.error,
  });

  PaginationState<T> copyWith({
    PaginationStatus? status,
    List<T>? items,
    bool? lastPage,
    String? error,
  }) {
    return PaginationState<T>(
      status: status ?? this.status,
      items: items ?? this.items,
      lastPage: lastPage ?? this.lastPage,
      error: error,
    );
  }
  
  @override
  List<Object?> get props => [status, items, lastPage, error];
}
