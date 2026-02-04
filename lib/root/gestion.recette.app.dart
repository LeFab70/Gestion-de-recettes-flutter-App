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
          toolbarTextStyle: TextStyle(fontWeight: FontWeight.bold),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.backgroundApp,
          centerTitle: true,

          actionsIconTheme: IconThemeData(
            color: AppColors.buttonTextColor,
            size: 35,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          backgroundColor: AppColors.backgroundLight,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.secondary,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.buttonBackground,
          foregroundColor: AppColors.buttonTextColor,
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
        ),
      ),

      home: GestionRecetteHome(),
    );
  }
}
