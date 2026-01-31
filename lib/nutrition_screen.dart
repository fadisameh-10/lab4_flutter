import 'package:flutter/material.dart';
import 'dessert_data.dart';
import 'dessert_model.dart';
import 'dessert_table.dart';
import 'total_calories_bar.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  List<Dessert> desserts = DessertData.getDesserts();

  int get totalCalories {
    return desserts
        .where((d) => d.isSelected)
        .fold(0, (sum, item) => sum + item.calories);
  }

  // Logic: Select one row
  void onRowSelected(bool? selected, Dessert dessert) {
    setState(() {
      dessert.isSelected = selected ?? false;
    });
  }

  // Logic: Select all rows
  void onSelectAll(bool? selected) {
    setState(() {
      for (var dessert in desserts) {
        dessert.isSelected = selected ?? false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data tables'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            DessertTable(
              desserts: desserts,
              onRowSelected: onRowSelected,
              onSelectAll: onSelectAll,
            ),
          ],
        ),
      ),
      bottomNavigationBar: TotalCaloriesBar(total: totalCalories),
    );
  }
}