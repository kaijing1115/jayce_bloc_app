import 'dart:math';
import 'package:jayce_app/config/define.dart';
import 'package:jayce_app/core/network/api_service.dart';
import 'package:jayce_app/data/data_sources/item_data.dart';
import 'package:jayce_app/data/models/item_model.dart';

abstract class BaseItemRepository {
  Future<List<Item>> fetchPage({required int page, required String query});
}

class ItemRepository extends ApiService implements BaseItemRepository {
  ItemRepository._internal();

  static final ItemRepository _instance = ItemRepository._internal();

  factory ItemRepository() => _instance;

  List getItems({
    required List list,
    required int startIndex,
    required int count,
    String? query,
    String searchKey = 'title',
  }) {
    Iterable filtered = list;

    if (query?.isNotEmpty == true) {
      filtered = filtered.where((item) {
        final value = item[searchKey]?.toLowerCase() ?? '';
        return value.contains(query!.toLowerCase());
      });
    }

    return filtered.skip(startIndex).take(count).toList();
  }

  @override
  Future<List<Item>> fetchPage({
    required int page,
    required String query,
  }) async {
    try {
      final random = Random();
      int randomNumber =
          Define.delayMin +
          random.nextInt(Define.delayMax - Define.delayMin + 1);
      await Future.delayed(Duration(milliseconds: randomNumber));
      final randomFail = Random().nextInt(100);
      if (randomFail < Define.failurePercentage) {
        throw "Simulated fetch error";
      }

      final result = getItems(
        list: itemData,
        startIndex: (page - 1) * Define.itemRowPerPage,
        count: Define.itemRowPerPage,
        query: query,
      );

      return List.from(result.map((item) => Item.fromJson(item)).toList());
    } catch (e) {
      throw Exception("$e");
    }
  }
}
