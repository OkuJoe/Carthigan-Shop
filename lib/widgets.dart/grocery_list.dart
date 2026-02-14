import 'package:carthigan_shop/data/dummy_items.dart';
import 'package:carthigan_shop/widgets.dart/new_item.dart';
import 'package:flutter/material.dart';
//import 'package:carthigan_shop/data/dummy_items.dart';
import 'package:carthigan_shop/grocery_item.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  final List<GroceryItem> _groceryItems = [];
  void _addItem() async {
    final newItem = await Navigator.of(
      context,
    ).push<GroceryItem>(MaterialPageRoute(builder: (ctx) => NewItem()));
    if (newItem == null) {
      return null;
    }
    setState(() {
      _groceryItems.add(newItem);
    });

    
  }

  void _removeItem (GroceryItem item) {
      setState(() {
        _groceryItems.remove(item);
      });
    }

  @override
  Widget build(BuildContext context) {
    Widget content = Center(child: Text('No Items Added Yet'));
    if (_groceryItems.isNotEmpty) {
      content = ListView.builder(
        itemCount: _groceryItems.length,
        itemBuilder: (ctx, index) => Dismissible(
          onDismissed: (direction) {_removeItem(_groceryItems[index]);},
          key: ValueKey(_groceryItems[index].id),
          child: ListTile(
            title: Text(_groceryItems[index].name),
            leading: Container(
              width: 24,
              height: 24,
              color: _groceryItems[index].category.color,
            ),
            trailing: Text(_groceryItems[index].quantity.toString()),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _addItem, icon: Icon(Icons.add))],
        title: Text('your GROceries'),
      ),
      body: content,
    );
  }
}
