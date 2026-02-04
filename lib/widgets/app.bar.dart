import 'package:flutter/material.dart';

// La classe doit implémenter PreferredSizeWidget pour être acceptée dans la propriété appBar d'un Scaffold
class AppBars extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onPressed; // Callback pour déclencher l'ajout depuis le parent

  const AppBars({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 70.00,
      // Icône décorative à gauche (Leading)
      leading: IconButton(onPressed: () {}, icon: const Icon(Icons.restaurant)),
      // Titre en majuscules avec style gras
      title: Text(
        "Recettes ccnb".toUpperCase(),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        // Bouton d'action pour ouvrir le formulaire d'ajout
        IconButton(
          onPressed: onPressed,
          icon: const Icon(Icons.add_circle),
          tooltip: 'Ajouter recette',
        ),
      ],
    );
  }

  // Définit la taille de l'AppBar. Ici, on force une hauteur de 80.0
  @override
  Size get preferredSize => const Size.fromHeight(80.00);


}