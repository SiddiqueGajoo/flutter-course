import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FirebaseRead extends StatefulWidget {
  const FirebaseRead({super.key});

  @override
  State<FirebaseRead> createState() => _FirebaseReadState();
}

class _FirebaseReadState extends State<FirebaseRead> {

  List<String> names = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          ElevatedButton(
            onPressed: () async {

              QuerySnapshot data =
              await FirebaseFirestore.instance
                  .collection('admin')
                  .get();

              setState(() {

                names.clear();

                for (int i = 0; i < data.docs.length; i++) {
                  names.add(data.docs[i]['name']);
                }

              });

            },
            child: Text('Get Data'),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: names.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(names[index]),
                );

              },
            ),
          ),

        ],
      ),
    );
  }
}
