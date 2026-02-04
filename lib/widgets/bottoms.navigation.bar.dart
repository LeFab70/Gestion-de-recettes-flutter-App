import 'package:flutter/material.dart';

class BottomsNavigationBar extends StatelessWidget {
  final Function(int) switchIndex;
  final int index;
  // appel de la function parent pour changer index au ontap
  const BottomsNavigationBar({super.key, required this.switchIndex, required this.index});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(

      iconSize: 30,
      currentIndex: index,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        const BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
      ],
      onTap:switchIndex,
    );
  }
}
