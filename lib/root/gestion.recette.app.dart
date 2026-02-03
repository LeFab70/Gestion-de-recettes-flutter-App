import '../screens/gestion.recette.home.dart';

import '../shares/colors/colors.app.dart';
import 'package:flutter/material.dart';
class GestionRecetteApp extends StatelessWidget {
  const GestionRecetteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        primaryColor: AppColors.primary,
        //couleur arriere plan principal
        scaffoldBackgroundColor: AppColors.backgroundApp,
        //Couleur app bar
        appBarTheme: AppBarTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(),
          toolbarTextStyle: TextStyle(fontWeight: FontWeight.w900),
          backgroundColor: Colors.redAccent,
          foregroundColor: AppColors.backgroundApp,
          //centerTitle: true,
          actionsIconTheme: IconThemeData(
            color: AppColors.buttonTextColor,
            size: 30,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.redAccent,//AppColors.buttonBackground,
          foregroundColor: AppColors.buttonTextColor,
          elevation: 20,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
        ),

      ),
      home: GestionRecetteHome(),
    );
  }
}
