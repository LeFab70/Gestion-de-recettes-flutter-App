class Recette {
  String recetteName;
  String recetteDescription;
  String recetteCategory;
  bool isFavorite;

  Recette({
    required this.recetteCategory,
    required this.recetteDescription,
    required this.recetteName,
    this.isFavorite=false
  });
}
