import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CrudFirebase extends StatefulWidget {
  const CrudFirebase({super.key});

  @override
  State<CrudFirebase> createState() => _CrudFirebaseState();
}

class _CrudFirebaseState extends State<CrudFirebase> {
  
  TextEditingController name = TextEditingController();
  TextEditingController fname = TextEditingController();
  String ? text;
  
  List <String> names = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD Operations in Firebase"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            //Create
            TextField(
              controller: name,
               
               decoration: InputDecoration(
                 hintText: "Enter your Name",
                 border: OutlineInputBorder(
                   borderSide: BorderSide()
                 )
               ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: fname,

              decoration: InputDecoration(
                  hintText: "Enter your Father Name",
                  border: OutlineInputBorder(
                      borderSide: BorderSide()
                  )
              ),
            ),
            TextButton(onPressed: (){

              //create a auto document id
              // FirebaseFirestore.instance.collection("my users").add({
              //   'Name':name.text,
              //   'Fathers Name':fname.text,
              // });

              // create the document id too
              FirebaseFirestore.instance.collection("my users").doc(name.text).set({
                'Name':name.text,
                'Fathers Name':fname.text,
              });
              // update the document and name fields
              // FirebaseFirestore.instance.collection("my users").doc(name.text).update({
              //   'Fathers Name':fname.text,
              // });
            }, child: Text("Upload your data")),
            
            SizedBox(height: 10,),
            IconButton(onPressed: () async{

              DocumentSnapshot data = await
              FirebaseFirestore.instance.collection("my users").doc("Ali").get(

              );

              setState(() {
                text =data['Name'];
              });
            }, icon: Icon(Icons.download)),
            SizedBox(height: 10,),

            Text(text.toString()),
            
            //Get all data in once
            IconButton(onPressed: () async{

              QuerySnapshot data = await
              FirebaseFirestore.instance.collection("my users").get(

              );
              
              for (int i = 0; i<data.docs.length; i++){
                names.add(data.docs[i]['Name']);
              }

              setState(() {
              });
            }, icon: Icon(Icons.download_for_offline_outlined)),
            SizedBox(height: 10,),
            Expanded(child: ListView.builder(
              itemCount: names.length,
                itemBuilder: (context, index){
              return Card(child: Text(names[index]),);
            })),

            SizedBox(height: 10,),
            TextButton(onPressed: (){
              FirebaseFirestore.instance.collection("my users").doc("Shahid").delete(
              );
            }, child: Text("Delete in firestore"))
          ],
        ),
      ),
    );
  }
}
