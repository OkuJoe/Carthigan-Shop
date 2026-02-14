import 'package:carthigan_shop/grocery_item.dart';
import 'package:flutter/material.dart';
import 'package:carthigan_shop/data/categories.dart'; // Ensure this path is correct
//import 'package:http/http.dart' as http;
class NewItem extends StatefulWidget {
  const NewItem({super.key});

  @override
  State<NewItem> createState() {
    return _NewItemState();
  }
}

class _NewItemState extends State<NewItem> {
  final _formKey = GlobalKey<FormState>();
  
  // 1. Add variables to store the user input
  var _enteredName = '';
  var _enteredQuantity = 1;
  var _selectedCategory = categories.entries.first.value;

  void _saveItem() {
    // 2. Check validation
    if (_formKey.currentState!.validate()) {
      // 3. Trigger onSaved for all fields
      _formKey.currentState!.save();
      
      Navigator.of(context).pop(GroceryItem(id: DateTime.now().toString(), name: _enteredName, quantity: _enteredQuantity, category: _selectedCategory));
      
      // For now, we just print the results. 
      // Later you can use Navigator.of(context).pop(...) to send data back.
     
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a new Item')),
      body: Padding(
        // 4. Fixed: Use EdgeInsets instead of EdgeInsetsGeometry
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                maxLength: 50,
                decoration: const InputDecoration(label: Text('Name')),
                validator: (value) {
                  // 5. Fixed: Added || (OR) operators
                  if (value == null ||
                      value.isEmpty ||
                      value.trim().length <= 1 ||
                      value.trim().length > 50) {
                    return 'Must be between 1 and 50 characters.';
                  }
                  return null;
                },
                // 6. Save the value to the variable
                onSaved: (value) {
                  _enteredName = value!;
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: const InputDecoration(label: Text('Quantity')),
                      keyboardType: TextInputType.number, // Good practice for numbers
                      initialValue: _enteredQuantity.toString(),
                      validator: (value) {
                        // 5. Fixed: Added || (OR) operators
                        if (value == null ||
                            value.isEmpty ||
                            int.tryParse(value) == null ||
                            int.tryParse(value)! <= 0) {
                          return 'Must be a valid, positive number.';
                        }
                        return null;
                      },
                      // 6. Save the value to the variable
                      onSaved: (value) {
                        _enteredQuantity = int.parse(value!);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField(
                      value: _selectedCategory, // Set initial value
                      items: [
                        for (final category in categories.entries)
                          DropdownMenuItem(
                            value: category.value,
                            child: Row(
                              children: [
                                Container(
                                  width: 16,
                                  height: 16,
                                  color: category.value.color,
                                  ),
                                const SizedBox(width: 6), // Added width so text isn't stuck to box
                                Text(category.value.title),
                              ],
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        // Update state immediately for dropdowns
                        setState(() {
                          _selectedCategory = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _resetForm, 
                    child: const Text('Reset'),
                  ),
                  ElevatedButton(
                    onPressed: _saveItem, 
                    child: const Text('Add Item'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}