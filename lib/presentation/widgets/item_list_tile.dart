import 'package:flutter/material.dart';
import 'package:jayce_app/data/models/item_model.dart';

class ItemListTile extends StatelessWidget {
  final int index;
  final Item item;
  const ItemListTile({super.key, required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(item.title ?? ''),
      subtitle: Text("id: ${item.id}"),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.deepPurple[50],
        ),
        child: Center(
          child: Text((index + 1).toString(), style: TextStyle(fontSize: 14)),
        ),
      ),
    );
  }
}
