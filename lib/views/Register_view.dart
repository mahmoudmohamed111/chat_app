import 'package:chat_app/constants.dart';
import 'package:chat_app/helper/snackbar.dart';
import 'package:chat_app/views/Chat_view.dart';
import 'package:chat_app/views/Login_view.dart';
import 'package:chat_app/widgets/Custom_Button.dart';
import 'package:chat_app/widgets/Custom_Textfield.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatefulWidget {
  static String id = "Register";

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String? email;

  String? password;

  UserCredential? credential;

  GlobalKey<FormState> formKey = GlobalKey();

  bool inasyncCall = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: inasyncCall,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 100),
                Image.asset(kLogo, height: 100),
                SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.center,
                  "Scholar Chat",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 80),
                Row(
                  children: [
                    Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                CustomTextFormField(
                  HintText: "Email",
                  onchange: (val) {
                    email = val;
                  },
                ),
                SizedBox(height: 10),
                CustomTextFormField(
                  ObscureText: true,
                  HintText: "Password",
                  onchange: (val) {
                    password = val;
                  },
                ),
                SizedBox(height: 10),
                CustomButton(
                  ButtonText: "Register",
                  ontap: () async {
                    if (formKey.currentState!.validate()) {
                      inasyncCall = true;
                      setState(() {});
                      try {
                        await RegisterUser();
                        ShowSnackbar(
                          context,
                          "you are Registered successfully!",
                        );
                        Navigator.of(
                          context,
                        ).pushNamed(ChatPage.id, arguments: email);
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          ShowSnackbar(
                            context,
                            'The password provided is too weak.',
                          );
                        } else if (e.code == 'email-already-in-use') {
                          ShowSnackbar(
                            context,
                            'The account already exists for that email.',
                          );
                        }
                      } catch (e) {
                        ShowSnackbar(
                          context,
                          'An error occurred. Please try again.',
                        );
                      }
                      inasyncCall = false;
                      setState(() {});
                    }
                  },
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.redAccent,
                          decoration: TextDecoration.underline,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  RegisterUser() async {
    credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email!,
      password: password!,
    );
  }
}
