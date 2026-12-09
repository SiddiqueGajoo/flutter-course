import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/main.dart';
import 'package:myfirstproject/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Localdb extends StatefulWidget {
  const Localdb({super.key});

  @override
  State<Localdb> createState() => _LocaldbState();
}

class _LocaldbState extends State<Localdb> {

  TextEditingController controller = TextEditingController();
  String name = "";

  @override
  void initState() {
    getData();
    super.initState();
  }

  Future<void>getData()async{
    final data = await SharedPreferences.getInstance();
    data.getString('name');
    setState(() {
      name = data.getString('name').toString();
    });
  }


  @override
  Widget build(BuildContext context) {



    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter Your Name",
                border: OutlineInputBorder(
                  borderSide: BorderSide(),

                )
              ),
            ),
            SizedBox(height: 10,),
            Text(name.toString()),
            SizedBox(height: 10,),

            ElevatedButton(onPressed: ()async{
              
              final data = await SharedPreferences.getInstance();
              data.setString('name', controller.text.trim());
              
              setState(() {
                name = controller.text.trim();
              });
            }, child: Text("Save data")),

            ElevatedButton(onPressed: ()async{
              final data = await SharedPreferences.getInstance();

              setState(() {
                name = data.getString('name').toString();
              });
            }, child: Text("Get Data"))
          ],
        ),
      )
    );
  }
}

