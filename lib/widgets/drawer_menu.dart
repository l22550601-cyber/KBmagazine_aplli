import 'package:flutter/material.dart';
import '../screens/add_redacteur.dart';
import '../screens/list_redacteurs.dart';

class DrawerMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Text("Menu")),

          ListTile(
            title: Text("Ajouter Rédacteur"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddRedacteur()),
              );
            },
          ),

          ListTile(
            title: Text("Informations Rédacteurs"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ListRedacteurs()),
              );
            },
          ),
        ],
      ),
    );
  }
}