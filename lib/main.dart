import 'package:developer_03_nano_social_platform/auth/auth.dart';
import 'package:developer_03_nano_social_platform/auth/login_or_register.dart';
import 'package:developer_03_nano_social_platform/firebase_options.dart';
import 'package:developer_03_nano_social_platform/pages/homepage.dart';
import 'package:developer_03_nano_social_platform/pages/profile_page.dart';
import 'package:developer_03_nano_social_platform/pages/users_page.dart';
import 'package:developer_03_nano_social_platform/theme/dark_mode.dart';
import 'package:developer_03_nano_social_platform/theme/light_mode.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nano Social PlatForm',
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
      theme: lightMode,
      darkTheme: darkMode,
      routes: {
        '/login_registrer_page':(context)=>const LoginOrRegister(),
        '/home_page':(context)=> Homepage(),
        '/profile_page':(context)=> ProfilePage(),
        '/user_page':(context)=>const UsersPage()
      },
    );
  }
}
