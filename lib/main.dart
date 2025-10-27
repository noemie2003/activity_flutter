import 'package:flutter/material.dart';
import 'menu_item_card.dart'; // Import the custom widget

void main() {
  runApp(const MyApp());
}

// Define the signature for the functions that will be passed
typedef ItemAction = void Function(String itemName, int itemPrice);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu App',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const Menu(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Menu extends StatelessWidget {
  const Menu({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {'name': 'hotdog', 'price': 120},
    {'name': 'Cheeseburger', 'price': 150},
    {'name': 'Salad', 'price': 100},
    {'name': 'Chicken', 'price': 180},
  ];

  // Function 1: Handles the selection action (for the card tap)
  void showSelectionDetails(BuildContext context, String name, int price) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You selected $name – ₱$price.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Function 2: Handles the ordering action (for the button press)
  void handleOrder(BuildContext context, String name, int price) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You ordered $name!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant Menu'),
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];

          // Passing the concrete functions to the custom widget parameters
          return MenuItemCard(
            itemName: item['name'] as String,
            itemPrice: item['price'] as int,
            
            // Pass the function for card tap
            onTapAction: (name, price) => showSelectionDetails(context, name, price), 
            
            // Pass the function for button press
            onOrderAction: (name, price) => handleOrder(context, name, price),          
          );
        },
      ),
    );
  }
}