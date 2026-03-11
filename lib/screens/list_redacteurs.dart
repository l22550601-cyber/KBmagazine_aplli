import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import 'edit_redacteur.dart';

class ListRedacteurs extends StatelessWidget {
  final service = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rédacteurs")),
      body: StreamBuilder(
        stream: service.getRedacteurs(),
        builder: (context, snapshot) {

          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());

          var docs = snapshot.data!.docs;

          return ListView(
            children: docs.map((doc) {
              return Card(
                child: ListTile(
                  title: Text(doc['nom']),
                  subtitle: Text(doc['specialite']),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditRedacteur(doc),
                            ),
                          );
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () async {
                          await service.deleteRedacteur(doc.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}