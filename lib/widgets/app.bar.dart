import 'package:flutter/material.dart';

class AppBars extends StatelessWidget implements PreferredSize {
  final VoidCallback onPressed;

  const AppBars({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 70.00,
      leading: IconButton(onPressed: () {}, icon: Icon(Icons.list)),
      title: Text("Recettes ccnb".toUpperCase()),
      actions: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(Icons.add_circle,color: Colors.white,),
          tooltip: 'Ajouter recette',
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(80.00); //kToolbarHeight);

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();
}
