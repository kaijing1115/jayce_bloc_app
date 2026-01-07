import 'package:jayce_app/bloc/item/item_bloc.dart';
import 'package:jayce_app/bloc/pagination/pagination_event.dart';
import 'package:jayce_app/bloc/pagination/pagination_state.dart';
import 'package:jayce_app/data/enums/pagination_status_enum.dart';
import 'package:jayce_app/data/models/item_model.dart';
import 'package:bloc_test/bloc_test.dart';

import 'item/fake_item_repository.dart';

void main() {
  blocTest<ItemBloc, PaginationState<Item>>(
    'stale response does not overwrite current state after query change',
    build: () => ItemBloc(repository: FakeItemRepository()),
    act: (bloc) async {
      bloc.add(PaginationSearch('first'));
      await Future.delayed(const Duration(milliseconds: 100));
      bloc.add(PaginationSearch('second'));
      await Future.delayed(const Duration(milliseconds: 500)); 
    },
    expect:
        () => [
          PaginationState<Item>(status: PaginationStatus.init),
          PaginationState<Item>(
            status: PaginationStatus.success,
            items: [Item(id: 2, title: 'Second')],
            lastPage: true,
          ),
        ],
  );
}
