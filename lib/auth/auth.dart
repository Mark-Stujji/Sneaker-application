import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:sneakers_ke/auth/login_or_signup.dart';
import 'package:sneakers_ke/pages/home_page.dart';
class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot){
        //user is logged in
            if(snapshot.hasData){
              return HomePage();
            }

        //userNot Logged In
            else{
              return LoginOrSignup();
            }

          });
  }
}
