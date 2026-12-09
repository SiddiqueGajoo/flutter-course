import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:myfirstproject/Firebase/HomePage.dart';
import 'package:myfirstproject/Firebase/SignUp_Firebase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Loginfirebase extends StatefulWidget {
  const Loginfirebase({super.key});

  @override
  State<Loginfirebase> createState() => _LoginfirebaseState();
}

class _LoginfirebaseState extends State<Loginfirebase> {
  final form = GlobalKey<FormState>();

  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();

  bool hidePassword = true;
  bool isLoading = false;

  @override
  void initState() {
    getData();
    super.initState();
  }
  Future<void>getData ()async{
    final data = await SharedPreferences.getInstance();
    email.text = data.getString('email').toString();
    pass.text = data.getString('pass').toString();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: form,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              SizedBox(height: 30),
              Text(
                "Welcome Back, \nLogin to your Account",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "Enter Your Email",
                  border: OutlineInputBorder(borderSide: BorderSide()),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: hidePassword,
                controller: pass,
                decoration: InputDecoration(
                  hintText: "Enter Your Password",
                  border: OutlineInputBorder(borderSide: BorderSide()),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    icon: hidePassword
                        ? Icon(Icons.visibility)
                        : Icon(Icons.visibility_off),
                  ),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {


                        if (!form.currentState!.validate()) {
                          return ;
                        }
                        setState(() {
                          isLoading = true;
                        });

                        try {
                          DocumentSnapshot data = await FirebaseFirestore
                              .instance
                              .collection("users")
                              .doc(email.text.trim())
                              .get();
                          if (data.exists) {
                            String password = data['Password'];
                            if (password == pass.text.trim()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Password Correct")),
                              );
                              final pref = await SharedPreferences.getInstance();
                              pref.setString('email', email.text.trim());
                              pref.setString('pass', pass.text);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomePageFirebase(
                                    email: email.text.trim(),
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Password Incorrect")),
                              );
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("User Not Exists")),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(e.toString())));
                        } finally {
                          if (mounted) {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        }
                      },
                child: isLoading ? CircularProgressIndicator() : Text("Login"),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpFirebase()),
                  );
                },
                child: Text("Don't have account? Signup"),
              ),
            ],
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }
}
