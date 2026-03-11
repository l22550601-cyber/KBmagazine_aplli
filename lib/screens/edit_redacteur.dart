import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class EditRedacteur extends StatelessWidget {
  final doc;

  EditRedacteur(this.doc);

  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    TextEditingController nom =
        TextEditingController(text: doc['nom']);

    TextEditingController spec =
        TextEditingController(text: doc['specialite']);

    return Scaffold(
      appBar: AppBar(title: Text("Modifier")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nom),
            TextField(controller: spec),

            ElevatedButton(
              child: Text("Enregistrer"),
              onPressed: () async {
                await service.updateRedacteur(
                  doc.id,
                  nom.text,
                  spec.text,
                );

                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}