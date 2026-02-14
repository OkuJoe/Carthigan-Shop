
import 'package:flutter/material.dart';

class Category {
const Category ({required this.title, this.color=Colors.yellowAccent});

final Color color;
final String title;


}

enum Categories {fruit, vegetables,meat,diary,carbs,sweets,spicesh,hygiene,convenince,other}