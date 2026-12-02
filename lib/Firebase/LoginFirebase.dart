import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:myfirstproject/home.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final form = GlobalKey<FormState>();
  TextEditingController userEmail = TextEditingController();
  TextEditingController userPass = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Center(
          child: Form(
            key: form,
            child: Column(
              children: [
                Text("Login Page"),
                TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      border: OutlineInputBorder(
                        borderSide: BorderSide()
                      )
                    ),
                    controller: userEmail),

                SizedBox(height: 10),
                TextFormField(
                    decoration: InputDecoration(
                        hintText: "Enter your Password",
                        border: OutlineInputBorder(
                            borderSide: BorderSide()
                        )
                    ),
                    controller: userPass),

                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async{
                    String ? enteredPass;
                    DocumentSnapshot data = await
                    FirebaseFirestore.instance.collection("my users").doc(userEmail.text).get(

                    );

                    if (data['email'] == userEmail.text &&  data ['pass']==userPass.text){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Home(

                          ),
                        ),
                      );
                    } else  {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(" Email or password Incorrect"),
                          backgroundColor: Colors.blue,
                        ),
                      );
                    }
                  },
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
