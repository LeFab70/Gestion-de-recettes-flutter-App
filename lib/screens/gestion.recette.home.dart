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

  void _addRecette() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save(); //le formulaire save les data
      //ajouter la recette dans la liste
      setState(() {
        _recettes.add(_addingRecettte);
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
                  _addingRecettte.recetteCategory,
                  'Categorie',
                  (val) => _addingRecettte.recetteCategory= val!,
                  (val) => _addingRecettte.recetteCategory = val!,
                ),

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _addRecette,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,//AppColors.buttonBackground,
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

  Widget _buildDropDownButton(
    String initialValue,
    String label,
    Function(String?) onSave,
    Function(String?) onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppColors.textColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.textColor),
        ),
      ),
      items: Categories.categories
          .map(
            (category) => DropdownMenuItem(
              value: category,
              child: Text(
                category,
                style: TextStyle(color: AppColors.textColor),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
      onSaved: onSave,
    );
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBars(onPressed: _showAddRecette,),
      body: Center(child: Text('Aucunes recettes pour le moment')),
      floatingActionButton: FloatingButtons(onPressed: _showAddRecette,),
    );
  }
}
