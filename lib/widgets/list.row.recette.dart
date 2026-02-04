import '../shares/colors/colors.app.dart';
import '../shares/data/recette.model.dart';
import 'package:flutter/material.dart';

class ListRowRecette extends StatelessWidget {
  final int position;
  // Note : onDelete est commenté car la suppression est maintenant gérée par le Dismissible dans le parent (RecetteList)
  // final Function(int) onDelete;

  final Function(Recette) onToggleFavoris; // Callback pour notifier le parent du changement d'état favori
  final Recette recette; // Objet de données représentant la recette actuelle

  const ListRowRecette({
    super.key,
    required this.position,
    required this.recette,
    required this.onToggleFavoris,
  });

  @override
  Widget build(BuildContext context) {
    // Utilisation d'une Card pour donner du relief et séparer visuellement les éléments
    return Card(
      color: AppColors.backgroundLight,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        // leading : Icône placée au début de la ligne (décoration)
        leading: const Icon(
          Icons.restaurant_menu_rounded,
          size: 30,
          color: AppColors.secondary,
        ),
        // title : Texte principal avec gestion du débordement (ellipsis)
        title: Text(
          recette.recetteName,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        // subtitle : Informations secondaires affichées sur maximum 2 lignes
        subtitle: Text(
          '${recette.recetteDescription} - Catégorie : ${recette.recetteCategory}',
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: const TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.w400,
          ),
        ),
        // trailing : Widget placé à la fin (Bouton pour basculer les favoris)
        trailing: IconButton(
          icon: Icon(
            // Changement dynamique de l'icône : Coeur plein si favori, étoile vide sinon
            recette.isFavorite ? Icons.favorite : Icons.star_border,
            color: AppColors.error,
            size: 35,
          ),
          onPressed: () {
            // Log de debug et exécution de la fonction passée par le parent
            debugPrint(recette.recetteName.toString());
            onToggleFavoris(recette);
          },
        ),
      ),
    );
  }
}