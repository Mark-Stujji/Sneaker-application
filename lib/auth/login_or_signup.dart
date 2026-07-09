import 'package:flutter/material.dart';
import 'package:sneakers_ke/pages/Login_page.dart';
import 'package:sneakers_ke/pages/sign_up_page.dart';
class LoginOrSignup extends StatefulWidget {
  const LoginOrSignup({super.key});

  @override
  State<LoginOrSignup> createState() => _LoginOrSignupState();
}

class _LoginOrSignupState extends State<LoginOrSignup> {
  //initially show login page
  bool showLoginPage = true;

  //toggle between login or sign up page
  void togglePages(){
    setState(() {
      showLoginPage = !showLoginPage;

    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage){
      return LoginPage(onTap: togglePages);
    }
    else{
      return SignUpPage(onTap:togglePages);


    }
  }
}
