import 'package:chat_app/constants.dart';
import 'package:chat_app/helper/snackbar.dart';
import 'package:chat_app/views/Chat_view.dart';
import 'package:chat_app/views/Register_view.dart';
import 'package:chat_app/widgets/Custom_Button.dart';
import 'package:chat_app/widgets/Custom_Textfield.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatefulWidget {
  static String id = "Login";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                      "Login",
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
                  ButtonText: "Login",
                  ontap: () async {
                    try {
                      credential = await FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                            email: email!,
                            password: password!,
                          );
                      Navigator.of(
                        context,
                      ).pushNamed(ChatPage.id, arguments: email);
                    } on FirebaseAuthException catch (e) {
                      {
                        if (e.code == 'invalid-credential') {
                          ShowSnackbar(context, "Email or password is wrong");
                        } else if (e.code == 'user-disabled') {
                          ShowSnackbar(context, 'Account is disabled');
                        } else if (e.code == 'too-many-requests') {
                          ShowSnackbar(
                            context,
                            'Too many failed attempts. Please wait.',
                          );
                        } else {
                          ShowSnackbar(
                            context,
                            'An error occurred: ${e.message}',
                          );
                        }
                      }
                    }
                  },
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "You don't have an account?",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(RegisterPage.id);
                      },
                      child: Text(
                        "Register",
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

  LoginUser() async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!, password: password!);
  }
}
