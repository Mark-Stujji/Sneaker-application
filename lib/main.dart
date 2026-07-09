import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakers_ke/auth/login_or_signup.dart';
import 'package:sneakers_ke/firebase_options.dart';
import 'package:sneakers_ke/models/shoes.dart';
import 'package:sneakers_ke/pages/Login_page.dart';
import 'package:sneakers_ke/pages/home_page.dart';
import 'package:sneakers_ke/pages/sign_up_page.dart';

import 'auth/auth.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
      ChangeNotifierProvider(
          create: (BuildContext context) => Shoes(),
  child: const MyApp()));


}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Auth(),
    );
  }
}


