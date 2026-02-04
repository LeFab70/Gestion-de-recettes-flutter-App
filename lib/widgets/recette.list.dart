import 'list.row.recette.dart';
import '../shares/colors/colors.app.dart';
import '../shares/data/recette.model.dart';
import 'package:flutter/material.dart';

class RecetteList extends StatelessWidget {
  final List<Recette> recettesList;
  final Function(int) onDeleteFromParent;
  final Function(Recette) onToggleFavorisFromParent;
  final String? emptyMessage; //gerer le message qui sera affiché
  //suivant cas favori vide ou liste recette vide
  const RecetteList({
    super.key,
    required this.recettesList,
    required this.onDeleteFromParent,
    required this.onToggleFavorisFromParent,
    this.emptyMessage = 'Aucune recette pour le moment',
  });

  @override
  Widget build(BuildContext context) {
    return recettesList.isEmpty
        ? Center(
      child: Text(
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        emptyMessage!,
        style: const TextStyle(fontSize: 24),
      ),
    )
        : ListView.builder(
      itemCount: recettesList.length,
      itemBuilder: (context, index) {
        final recette = recettesList[index];

        // AJOUT : Animation d'entrée pour chaque ligne
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 600),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeOutQuad,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - value)), // Glissement fluide
                child: child,
              ),
            );
          },
          child: Dismissible(
            key: ValueKey(recette), // Utilisation de l'objet pour la clé
            direction: DismissDirection.endToStart,

            // AJOUT : Bloc de confirmation avant la suppression
            confirmDismiss: (direction) async {
              return await showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text("Confirmation"),
                  content: Text("Supprimer '${recette.recetteName}' ?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: const Text("ANNULER"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      child: const Text("OUI", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },

            onDismissed: (direction) {
              // On appelle la suppression seulement si confirmé
              onDeleteFromParent(index);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${recette.recetteName} supprimée"),
                  backgroundColor: AppColors.textColor,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            background: Container(
              color: AppColors.error,
              alignment: Alignment.centerRight, // Aligné à droite pour le swipe
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(
                Icons.delete,
                color: AppColors.buttonTextColor,
              ),
            ),
            child: Center(
              child: ListRowRecette(
                onToggleFavoris: onToggleFavorisFromParent,
                recette: recette,
                position: index,
                // onDelete: (index) {
                //   onDeleteFromParent(index);
                // },
              ),
            ),
          ),
        );
      },
    );
  }
}