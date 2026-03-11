import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class AddRedacteur extends StatelessWidget {
  final nomController = TextEditingController();
  final specController = TextEditingController();

  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter Rédacteur")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomController,
              decoration: InputDecoration(labelText: "Nom"),
            ),
            TextField(
              controller: specController,
              decoration: InputDecoration(labelText: "Spécialité"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Ajouter"),
              onPressed: () async {
                await service.addRedacteur(
                  nomController.text,
                  specController.text,
                );

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Succès"),
                    content: Text("Rédacteur ajouté"),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}