class Recipe {
  final String id;
  String title;
  String imageUrl;
  List<String> ingredients;
  String instructions;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions,
  });
}