import 'package:jayce_app/data/models/response_entity.dart';

abstract class ApiService {
  Future<ResponseEntity<T>> loadEntity<T>({
     T Function(dynamic)? decoder,
     dynamic testData,
     bool checkData = true,
     String? dataKey,
  }) async {
    return ResponseEntity<T>.fromJson(
      testData,
      fromJsonT: decoder,
      checkData: checkData,
      dataKey: dataKey
    );
  }
}