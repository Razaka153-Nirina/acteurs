// import 'package:flutter_test/flutter_test.dart';
// import 'package:acteurs/model/film.dart';
// import 'package:acteurs/service/film_service.dart';

// void main() {

//   group("Classe Film", () {

    
//     test("Conversion JSON",() {
//      //expect(1, 1);  // 1 est égal à 1, le test passe
//      String str =
//         '''
//         {
//     "film_id": 5,
//     "titre": "Groom Service",
//     "titre_original": "Four Rooms",
//     "annee": 1995,
//     "sortie": "1995-12-09",
//     "duree": 98,
//     "serie_id": null,
//     "slogan": null,
//     "pays": [
//       "us"
//     ],
//     "created_at": "2026-05-12T09:26:57+02:00",
//     "updated_at": null
//   }
//         ''';
//       Film result = Film.fromJson(str);
//       Film origine = Film(
//           filmId: 5,
//           titre: "Groom Service",
//           titreOriginal: "Four Rooms",
//           annee: 1995,
//           sortie: "1995-12-09",
//           duree: 98,
//           serieId: null,
//           slogan: null,
//           pays: ["us"],
//           createdAt: "2026-05-12T09:26:57+02:00",
//           updatedAt: null
//       );
       

//       expect(result, origine);    //operateur ==
//         });
    
//           titre: "La Guerre des étoiles",
//           votes: null,
//           genres: ["Aventure", "Action", "Science-Fiction"],
//           filmId: 11
//       );
       

//       expect(result, origine);    //operateur ==
//         });
    
//     test ("Appel API", () async {

//       final result = await fetchRoles(3);

//       expect(result.length, 29);
//       expect(result, isNotEmpty);
//       expect(result[1].titre, "Apocalypse Now");

//       final acteur2 = await fetchRoles(1245);
//       expect(acteur2, isNotEmpty); 
//       expect(acteur2.length, 3);
//       expect(acteur2[2].alias, "Major Motoko Kusanagi (Mira Killian)");
//       expect(acteur2[2].titre, "Ghost in the Shell"); 
//     });
//   });
// }