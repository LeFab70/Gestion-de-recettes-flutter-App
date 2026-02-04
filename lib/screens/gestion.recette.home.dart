import '../widgets/bottoms.navigation.bar.dart';

import '../widgets/recette.list.dart';

import '../shares/data/categories.dart';

import '../shares/colors/colors.app.dart';

import '../shares/data/recette.model.dart';

import '../widgets/app.bar.dart';
import '../widgets/floating.buttons.dart';
import 'package:flutter/material.dart';

class GestionRecetteHome extends StatefulWidget {
  const GestionRecetteHome({super.key});

  @override
  State<GestionRecetteHome> createState() => _GestionRecetteHomeState();
}

class _GestionRecetteHomeState extends State<GestionRecetteHome> {
  late final List<Recette> _recettes;
  late Recette _addingRecettte;

  //pour gerer les index d'affichage des differents ecrans à afficher

  int _indexScreen = 0;

  //variable pour gerer les filtres par categorie
  String _selectedCategory = 'Toutes';

  //function de selectionCategorie
  void _filterByCategory(String? category) {
    setState(() {
      _selectedCategory = category ?? 'Toutes';
    });
  }

  //function pour gerer le changement de screen de hom à favorite et vise verca
  void switchIndex(int index) {
    setState(() {
      _indexScreen = index;
      debugPrint(index.toString());
    });
  }

  @override
  void initState() {
    super.initState();
    _addingRecettte = Recette(
      recetteName: '',
      recetteDescription: '',
      recetteCategory: 'Déjeuner',
    );
    _recettes = [];
  }

  //_formKey permet la gestion de la validation du form et autres opérations
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void resetRecipe(Recette recipe) {
    recipe = Recette(
      recetteName: '',
      recetteDescription: '',
      recetteCategory: 'Déjeuner',
    );
  }

  void _addRecette() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save(); //le formulaire save les data
      //ajouter la recette dans la liste
      setState(() {
        final Recette newRecipe = Recette(
          recetteCategory: _addingRecettte.recetteCategory,
          recetteDescription: _addingRecettte.recetteDescription,
          recetteName: _addingRecettte.recetteName,
        );
        _recettes.add(newRecipe);
        resetRecipe(
          _addingRecettte,
        ); // reinitialiser la recette de base pour les autres enregistrements
        //fermer la fenetre courante et retourner à la fenetre precedente
        Navigator.of(context).pop();
      });
    }
  }

  void _deleteRecette(int position) {
    setState(() {
      _recettes.removeAt(position);
    });
  }

  void _showAddRecette() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      // Permet au panneau de monter quand le clavier apparaît
      backgroundColor: Colors.transparent,
      // Pour avoir des bords arrondis propres
      builder: (context) => Padding(
        // Padding dynamique pour que le clavier ne cache pas les champs
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Ajouter une recette",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  "Nom de la recette",
                  (val) => _addingRecettte.recetteName = val!,
                  Icons.title,
                ),
                const SizedBox(height: 10),
                _buildTextField(
                  "Description",
                  (val) => _addingRecettte.recetteDescription = val!,
                  Icons.description,
                ),
                const SizedBox(height: 10),
                _buildDropDownButton(
                  initialValue: _addingRecettte.recetteCategory,
                  label: 'Categorie',
                  itemsList: Categories.categories,
                  onChanged: (val) =>
                      setState(() => _addingRecettte.recetteCategory = val!),
                  onSave: (val) => _addingRecettte.recetteCategory = val!,
                ),

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _addRecette,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonBackground,
                      foregroundColor: AppColors.buttonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "Enregistrer la recette",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Petit helper pour éviter la répétition de code
  Widget _buildTextField(
    String label,
    Function(String?) onSave,
    IconData icon, {
    bool isNumber = false,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.textColor),
        ),
      ),
      keyboardType: isNumber
          ? TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      validator: (value) {
        if (value == null || value.isEmpty) return "Champ requis";
        if (isNumber && double.tryParse(value) == null)
          return "Nombre invalide";
        return null;
      },
      onSaved: onSave,
    );
  }

  Widget _buildDropDownButton({
    required String initialValue,
    required String label,
    required List<String> itemsList, // On passe la liste en paramètre
    required Function(String?) onChanged,
    Function(String?)? onSave, // Optionnel car inutile pour le filtre
  }) {
    return DropdownButtonFormField<String>(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.filter_list),
        // Un petit icône pour le style
        labelStyle: const TextStyle(color: AppColors.textColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          // Changement pour garder le contour
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: itemsList
          .map(
            (category) => DropdownMenuItem(
              value: category,
              child: Text(
                category,
                style: const TextStyle(color: AppColors.textColor),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
      onSaved: onSave,
    );
  }

  void _toggleFavorite(Recette recette) {
    setState(() {
      recette.isFavorite = !recette.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Recette> filteredRecettes = _recettes.where((r) {
      bool matchesTab = (_indexScreen == 0) || r.isFavorite; // Filtre onglet
      bool matchesCategory =
          (_selectedCategory == 'Toutes') ||
          (r.recetteCategory == _selectedCategory); // Filtre catégorie
      return matchesTab && matchesCategory;
    }).toList();
    return Scaffold(
      appBar: AppBars(onPressed: _showAddRecette),
      body: Column(
        children: [
          // Barre de filtre stylisée comme le formulaire
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: _buildDropDownButton(
              label: "Filtrer par catégorie",
              initialValue: _selectedCategory,
              itemsList: ['Toutes', ...Categories.categories],
              // On ajoute "Toutes" ici
              onChanged: _filterByCategory,
            ),
          ),
          // liste
          Expanded(
            child: _indexScreen == 0
                ? RecetteList(
                    recettesList: filteredRecettes,
                    onDeleteFromParent: _deleteRecette,
                    onToggleFavorisFromParent: _toggleFavorite,
                  )
                : //FavoriteListRecipe(),
                  RecetteList(
                    recettesList: filteredRecettes
                        .where((recipe) => recipe.isFavorite)
                        .toList(),
                    // parcourir pour avoir les recettes ou favoris est true
                    onDeleteFromParent: _deleteRecette,
                    emptyMessage: "Vous n'avez pas encore de favoris ❤️",
                    //passage de la fonction de toggle pour isfavorite
                    onToggleFavorisFromParent: _toggleFavorite,
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingButtons(onPressed: _showAddRecette),
      bottomNavigationBar: BottomsNavigationBar(
        switchIndex: switchIndex,
        index: _indexScreen,
      ),
    );
  }
}
