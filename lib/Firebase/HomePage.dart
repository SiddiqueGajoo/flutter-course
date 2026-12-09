import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomePageFirebase extends StatefulWidget {
  HomePageFirebase({required this.email,super.key});
 final email;
  @override
  State<HomePageFirebase> createState() => _HomePageFirebaseState();
}

class _HomePageFirebaseState extends State<HomePageFirebase> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder<DocumentSnapshot>(stream: FirebaseFirestore.instance.collection("users").doc(widget.email).snapshots(), 
            builder: (context, snapshot){
          return ListTile(
            leading: CircleAvatar(
              radius: 23,
                backgroundImage:  NetworkImage(snapshot.data!['Profile'])),
            title: Text(snapshot.data!["Name"]),
          );
            })

      ),
      body: Center(child: Text("HomePage"),),
    );
  }
}

