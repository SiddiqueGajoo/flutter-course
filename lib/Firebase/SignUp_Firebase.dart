import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SignUpFirebase extends StatefulWidget {
  const SignUpFirebase({super.key});

  @override
  State<SignUpFirebase> createState() => _SignUpState();
}

class _SignUpState extends State<SignUpFirebase> {
  //It check all the forms of form state (screen)
  final form = GlobalKey<FormState>();

  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController confirmPass = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController profile = TextEditingController();
  TextEditingController name = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign up Screen"),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          // Wrap all your forms into Form and pass the Key so it validate the state
          children:[
            Form(
            key: form,
            child: Column(
              children: [
                SizedBox(height: 20),
                TextFormField(
                  controller: name,
                  decoration: InputDecoration(
                    labelText: "Name",
                    hintText: "Enter Your Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Name cannot be empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter Your Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email cannot be empty";
                    } else if (!value.contains("@") ||
                        !value.contains("gmail.com")) {
                      return "Plz Write valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: pass,
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Enter Your Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password cannot be empty";
                    } else if (value.length < 6) {
                      return "Password must be 6 digits";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: confirmPass,
                  decoration: InputDecoration(
                    labelText: "Confirm Password",
                    hintText: "Enter Your Confirm Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Confirm Password cannot be empty";
                    } else if (confirmPass.text.trim() != pass.text.trim()) {
                      return "Confirm Password must be same as Original Password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: profile,
                  decoration: InputDecoration(
                    labelText: "Profile Pic Link",
                    hintText: "Enter Your Profile Pic Link",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password cannot be empty";
                    }
                    return null;
                  },
                ),


                ElevatedButton(

                  onPressed: () async {
                    // First validate the form
                    if (!form.currentState!.validate()) {
                      return;
                    }

                    try {
                      // Check whether email already exists
                      DocumentSnapshot data = await FirebaseFirestore
                          .instance
                          .collection("users")
                          .doc(email.text.trim())
                          .get();

                      if (!data.exists) {
                        // Save user information
                        await FirebaseFirestore.instance
                            .collection("users")
                            .doc(email.text.trim())
                            .set({
                          'Name': name.text.trim(),
                          'Email': email.text.trim(),
                          'Password': pass.text.trim(),
                          'Profile': profile.text.trim(),
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Saved data successfully"),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Email already exists, please try another email",
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())),
                      );
                    }
                  },
                  child: Text("Submit your detail"),
                )
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
