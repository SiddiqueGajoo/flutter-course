import 'package:flutter/material.dart';
import 'package:myfirstproject/Firebase/LoginFirebase.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});



  @override
  State<SplashScreen> createState() => _SplashScreenState();

}

class _SplashScreenState extends State<SplashScreen> {



  @override
  void initState() {
    LoginPage();
    super.initState();
  }

  Future <void> LoginPage()async{
    await Future.delayed(Duration(seconds: 3));

    Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginfirebase()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Splash Screen"),
      ),
      body: Center(
        child: Image(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwNRVy_yZeUT_Kvz0Q0zRwX-6-iA3KSbZGRkqXMpA28w&s=10")),
      ),
    );
  }
}
