import 'package:equatable/equatable.dart';

class Item extends Equatable {
  final int? id;
  final String? title;

  const Item({this.id, this.title});

  factory Item.fromJson(Map<String, dynamic> json) =>
      Item(id: json["id"], title: json["title"]);

  Map<String, dynamic> toJson() => {"id": id, "title": title};

  @override
  List<Object?> get props => [id, title];
}
