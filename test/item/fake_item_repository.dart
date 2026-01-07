import 'package:jayce_app/data/models/item_model.dart';
import 'package:jayce_app/data/repositories/item_repository.dart';

class FakeItemRepository extends BaseItemRepository {
  @override
  Future<List<Item>> fetchPage({required int page, required String query}) async {
    if (query == 'first') return [Item(id: 1, title: 'First')];
    if (query == 'second') return [Item(id: 2, title: 'Second')];
    return [];
  }
}