import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        // TODO Task 1.1 : display a 20x20 square with the category color
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: SizedBox.square(
                dimension: 20,
                child: ColoredBox(color: grocery.category.color),
              ),
            ),

            Text(grocery.name),
          ],
        ),

        trailing: Text("${grocery.quantity}"),

        // TODO Task 1.2 : display the grocery quantity
      ),
    );
  }
}
