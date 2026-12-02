import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirebaseStreambuilder extends StatefulWidget {
  const FirebaseStreambuilder({super.key});

  @override
  State<FirebaseStreambuilder> createState() => _FirebaseStreambuilderState();
}

class _FirebaseStreambuilderState extends State<FirebaseStreambuilder> {
  
  Color getColor (String name){
    if (name == 'blue'){
      return Colors.blue;
    }if (name == 'orange'){
      return Colors.orange;
    }
    return Colors.green;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance.collection("my users").doc("Ali").snapshots(),

          builder: (context, snapshot){
            if (snapshot.data == null) {
              return Center(child: Text("No data found"),);
            } if (snapshot.connectionState == ConnectionState.waiting){
              return CircularProgressIndicator();
            }
            final doc = snapshot.data;
            if (doc!.exists && snapshot.data ==null ){
              return Center(child: Text("No namefield found"),);

            }

            return Card(
              color: getColor(doc['color']),
              child: Text("Name  = ${doc['Name']} and Id =  ${doc.id}, ${doc['color']}"),
            );
          }),
    );
  }
}
