import 'package:acteurs/model/role.dart';
import 'package:custom_cached_image/custom_cached_image.dart';
import 'package:flutter/material.dart';
import 'package:acteurs/repository/role_repository.dart';

// lien img : https://img.neotech.fr/cgi/images/tr:quality=50/cinema%2fprofiles%2f2.jpg

//classe d état pour gérer les données qui vont changer
class RoleView extends StatefulWidget{
  const RoleView({super.key, required this.personneId, required this.nom});

  final String nom;
  final int personneId;

  @override
  State<RoleView> createState() => _RoleViewState();

}

//et un classe du widget
//le build est obligatoire
// _ underscore indique que la classe est privée
class _RoleViewState extends State<RoleView>{

  late Future<List<Role>> _futureRoles;
  final int personneId = 1003;
  final RoleRepository _repository = RoleRepository();

  @override
  void initState(){
    super.initState();
    _futureRoles = _repository.getRoles(widget.personneId); //on affiche la liste des rôles dans la console
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( //scaffold = squelette de l'application
        appBar : AppBar(title: Text("Rôles")),
        body: FutureBuilder(
          future: _futureRoles,
          builder: (context, snapshot){

            if (snapshot.connectionState == ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty){
              return const Center (child: Text('Aucun rôle trouvé'));
            }

            if (snapshot.hasError){
              return const Center(child: Text('Erreur de communication'));
            }

            final roles = snapshot.data!; // "!" pour dire que data n'est pas null
            return ListView.builder(
              itemCount: roles.length,   //nombre d'éléments dans la liste
              itemBuilder: (context, index) {     //itemBuilder = fonction pour construire une ligne 
                return ListTile( 
                  title: Text(roles[index].titre),   //titre
                subtitle: Text("${roles[index].alias} ${roles[index].annee}  / ${roles[index].duree}"),    //sous-titre
                  leading:CustomCachedImage(
                    height: 42, 
                    width: 42, 
                    imageUrl: "https://img.neotech.fr/cgi/images/tr:quality=50/cinema%2fposters%2f${roles[index].filmId}.jpg", 
                    borderRadius: 21,
                    errorWidget: Image.asset('images/profile.jpg'),
                    fit: BoxFit.cover,),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => FilmView(),
                        ),
                      );
                    },
                );  //tuile 
              },
            );
          },
        ),
      );  
  }

}