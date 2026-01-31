
class Dessert {
  final String name;
  final int calories;
  bool isSelected;

  Dessert({
    required this.name,
    required this.calories,
    this.isSelected = false,
  });
}