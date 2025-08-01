import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:developer_03_nano_social_platform/components/my_button.dart';
import 'package:developer_03_nano_social_platform/components/my_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../helper/helper_functions.dart';

class RegisterPage extends StatefulWidget {
  void Function()? onTap;

  RegisterPage({super.key,required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController userController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPwController = TextEditingController();

  //login method
  Future<void> registerUser() async {
    //show loading circle
    showDialog(context: context,
        builder: (context)=> const Center(
      child: CircularProgressIndicator(),
    ),);
    //make sure password match
    if(passwordController.text != confirmPwController.text){
      Navigator.pop(context);
      //show error message to user
      displayMessageToUser("Password don't match",context);
    }
    //try creating the user
    else{
      try{
        UserCredential? userCredential = await
        FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );

        createUserDocument(userCredential);

        if(context.mounted) Navigator.pop(context);
      }on FirebaseAuthException catch (e){
        Navigator.pop(context);
        //display erro message to user
        displayMessageToUser(e.code, context);
      }

    }
    }
    //create userdocument and collect them in firebase
  Future<void> createUserDocument(UserCredential? userCredential) async{
    if(userCredential != null && userCredential.user !=null){
      await FirebaseFirestore.instance.collection("Users").doc(userCredential.user!.email).set({
        'email': userCredential.user!.email,
        'username':userController.text,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //logo
                Icon(
                  Icons.person,
                  size: 80,
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                //appname
                SizedBox(
                  height: 25,
                ),
                const Text(
                  "M I N I M A L",
                  style: TextStyle(fontSize: 20),
                ),
                //userName
                SizedBox(height: 50,),
                MyTextfield(
                    hintText: "userName",
                    obscureText: false,
                    controller: userController
                ),
                SizedBox(height: 10,),
                //emailfield
                MyTextfield(
                    hintText: "Email",
                    obscureText: false,
                    controller: emailController),
                //passwordfield
                SizedBox(height: 10,),
                MyTextfield(
                    hintText: "Password",
                    obscureText: true,
                    controller: passwordController),
                //confirmPassword
                SizedBox(height: 10,),
                MyTextfield(
                    hintText: "ConfirmPassword",
                    obscureText: true,
                    controller: confirmPwController),
                //forgetpassword
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Forget Password?',
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary),
                    )
                  ],
                ),
                //sign in button
                SizedBox(height: 25,),
                MyButton(
                  text: 'Register',
                  onTap: registerUser,
                ),
                //don't have an account? Register here
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already  have an account.",style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
                    GestureDetector(
                        onTap: widget.onTap,
                        child: Text(" Login Here!!",style: TextStyle(fontWeight: FontWeight.bold),))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
