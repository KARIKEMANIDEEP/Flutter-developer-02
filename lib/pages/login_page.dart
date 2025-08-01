import 'package:developer_03_nano_social_platform/components/my_button.dart';
import 'package:developer_03_nano_social_platform/components/my_textfield.dart';
import 'package:developer_03_nano_social_platform/helper/helper_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final void Function()? onTap;
  LoginPage({super.key,required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  //login method
  void login() async{
    //show dialogue circle
    showDialog(
        context: context,
        builder: (context)=>Center(
          child: CircularProgressIndicator(),
        ));
    //try sign in
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text
      );
      //pop loading circle
      if(context.mounted) Navigator.pop(context);
    }
    on FirebaseAuthException catch(e){
      //pop loading circle
      Navigator.pop(context);
      displayMessageToUser(e.code, context);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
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
              SizedBox(
                height: 50,
              ),
              //emailfield
              MyTextfield(
                  hintText: "Email",
                  obscureText: false,
                  controller: emailController),
              //passwordfield
              SizedBox(
                height: 10,
              ),
              MyTextfield(
                  hintText: "Password",
                  obscureText: true,
                  controller: passwordController),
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
                text: 'Login',
                onTap: login,
              ),
              //don't have an account? Register here
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?",style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
                  GestureDetector(
                    onTap: widget.onTap,
                      child: Text(" Register Here!!",style: TextStyle(fontWeight: FontWeight.bold),))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
