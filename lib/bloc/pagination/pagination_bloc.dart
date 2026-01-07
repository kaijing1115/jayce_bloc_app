import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jayce_app/bloc/pagination/pagination_event.dart';
import 'package:jayce_app/bloc/pagination/pagination_state.dart';
import 'package:jayce_app/data/enums/pagination_status_enum.dart';
import 'package:rxdart/rxdart.dart';

abstract class PaginationBloc<T>
    extends Bloc<PaginationEvent, PaginationState<T>> {
  final int pageSize;
  int _page = 1;
  String _query = '';

  PaginationBloc({this.pageSize = 20}) : super(PaginationState<T>()) {
    on<PaginationFetching>(_onFetchData);
    on<PaginationRefreshing>(_onRefreshing);
    on<PaginationSearch>(
      _onSearch,
      transformer: _debounce(const Duration(milliseconds: 400)),
    );
  }

  Future<List<T>> fetchData(int page, {String? query});

  Future<void> _onFetchData(
    PaginationFetching event,
    Emitter<PaginationState<T>> emit,
  ) async {
    if (state.lastPage) return;

    if (_page > 1) {
      emit(state.copyWith(status: PaginationStatus.loading));
    }

    try {
      final items = await fetchData(_page, query: _query);
      emit(
        state.copyWith(
          status: PaginationStatus.success,
          items: List.of(state.items)..addAll(items),
          lastPage: items.length < pageSize,
        ),
      );
      _page++;
    } catch (e) {
      emit(
        state.copyWith(
          status:
              _page == 1
                  ? PaginationStatus.failure
                  : PaginationStatus.loadNextFailure,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshing(
    PaginationRefreshing event,
    Emitter<PaginationState<T>> emit,
  ) async {
    _page = 1;
    emit(PaginationState<T>());
    add(PaginationFetching());
  }

  Future<void> _onSearch(
    PaginationSearch event,
    Emitter<PaginationState<T>> emit,
  ) async {
    _query = event.query;
    _page = 1;

    emit(PaginationState<T>());
    try {
      final items = await fetchData(_page, query: _query);
      emit(
        PaginationState<T>(
          status: PaginationStatus.success,
          items: items,
          lastPage: items.length < pageSize,
        ),
      );
      _page++;
    } catch (e) {
      emit(
        PaginationState<T>(
          status: PaginationStatus.failure,
          error: e.toString(),
        ),
      );
    }
  }

  EventTransformer<E> _debounce<E>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
  }
}
