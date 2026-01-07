import 'package:jayce_app/bloc/pagination/pagination_bloc.dart';
import 'package:jayce_app/data/models/item_model.dart';
import 'package:jayce_app/data/repositories/item_repository.dart';

class ItemBloc extends PaginationBloc<Item> {
  final BaseItemRepository _itemRepository;

  ItemBloc({BaseItemRepository? repository})
    : _itemRepository = repository ?? ItemRepository();

  @override
  Future<List<Item>> fetchData(int page, {String? query}) async {
    return _itemRepository.fetchPage(page: page, query: query ?? '');
  }
}
