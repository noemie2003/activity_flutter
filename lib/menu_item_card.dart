import 'package:flutter/material.dart';

typedef ItemAction = void Function(String itemName, int itemPrice);

class MenuItemCard extends StatelessWidget {
  final String itemName;
  final int itemPrice;
  
  // Parameters to accept the functions from the parent widget
  final ItemAction onTapAction;
  final ItemAction onOrderAction;

  const MenuItemCard({
    super.key,
    required this.itemName,
    required this.itemPrice,
    required this.onTapAction, // Function for card tap
    required this.onOrderAction, // Function for button press
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Executes the function passed by the Menu widget
      onTap: () => onTapAction(itemName, itemPrice),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: ListTile(
          leading: const Icon(Icons.fastfood, color: Colors.orange),
          title: Text(itemName),
          subtitle: Text('₱$itemPrice'),
          trailing: ElevatedButton(
            child: const Text('Order'),
            // Executes the function passed by the Menu widget
            onPressed: () => onOrderAction(itemName, itemPrice),
          ),
        ),
      ),
    );
  }
}