class ResponseEntity<T> {
  late bool success;
  String? message;
  String? code;

  T? data;
  List<T> dataList = [];

  ResponseEntity({required this.success, required this.message, this.code});

  ResponseEntity.fromJson(Map json, {T Function(Object json)? fromJsonT, bool checkData = true, String? dataKey}) {

    code = json['code'];
    success = false;
    message = "Something went wrong! Please try again later.";

    if (json['message']?.isNotEmpty == true) {
      message = json['message'];
    }
    else if (json['msg']?.isNotEmpty == true) {
      message = json['msg'];
    }

    String jsonDataKey = dataKey?.isNotEmpty == true ? dataKey! : "data";

    var jsonData = checkData ? (json[jsonDataKey] ?? json) : json;
    if (jsonData != null && success == true) {
      if (jsonData is List) {
        if(fromJsonT != null) {
          dataList = List.from(jsonData.map((item) => fromJsonT.call(item)).toList());
        }
        else {
          dataList = List.from(jsonData);
        }
      } else {
        if (fromJsonT != null) {
          data = fromJsonT(jsonData);
        } else {
          data = jsonData;
        }
      }
    }
  }
}
