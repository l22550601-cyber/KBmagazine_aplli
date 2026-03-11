import 'package:flutter/material.dart';
import '../widgets/drawer_menu.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerMenu(), //  AJOUT IMPORTANT

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Magazine Infos"),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.search),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.asset(
              "assets/images/kk.jpg",
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Bienvenue au KBMagazine Infos",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Votre magazine numérique, votre source d'inspiration",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                   "Magazine Infos est bien plus qu'un simple magazine d'informations. "
                    "C'est votre passerelle vers le monde, une source inestimable de "
                    "connaissances et d'actualités soigneusement sélectionnées pour vous "
                    "éclairer sur les enjeux mondiaux, la culture, la science et même "
                    "le divertissement.",
                    textAlign: TextAlign.justify,
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [

                Column(
                  children: [
                    Icon(Icons.phone, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("TEL")
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.email, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("MAIL")
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.share, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("PARTAGE")
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),
             Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [

                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child:    Image.asset(
              "assets/images/b.jpg",
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child:     Image.asset(
              "assets/images/bb.jpg",
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}