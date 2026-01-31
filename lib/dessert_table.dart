import 'package:flutter/material.dart';
import 'dessert_model.dart';

class DessertTable extends StatelessWidget {
  final List<Dessert> desserts;
  final Function(bool?, Dessert) onRowSelected;
  final Function(bool?) onSelectAll;

  const DessertTable({
    super.key,
    required this.desserts,
    required this.onRowSelected,
    required this.onSelectAll,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Nutrition',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            DataTable(
              onSelectAll: onSelectAll,
              columns: const [
                DataColumn(label: Text('Dessert (100g serving)')),
                DataColumn(label: Text('Calories'), numeric: true),
              ],
              rows: desserts.map((dessert) {
                return DataRow(
                  selected: dessert.isSelected,
                  onSelectChanged: (selected) => onRowSelected(selected, dessert),
                  cells: [
                    DataCell(Text(dessert.name)),
                    DataCell(Text(dessert.calories.toString())),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}