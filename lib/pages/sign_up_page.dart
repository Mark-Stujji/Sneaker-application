import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sneakers_ke/components/my_button.dart';
import 'package:sneakers_ke/pages/Login_page.dart';

import '../components/my_textfield.dart';
class SignUpPage extends StatefulWidget {
  final VoidCallback onTap;
  const SignUpPage({super.key,
  required this.onTap});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final fullnameController = TextEditingController();
  final emailnameController= TextEditingController();
  final yourpasswordController = TextEditingController();
  final confirmpasswordController=TextEditingController();


  void showError(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Error"),
          content: Text(message),
        );
      },
    );
  }


  //method for creating user
  void signupUser() async {
    //show loading circle
    showDialog(context: context, builder: (context)=> Center(
      child: CircularProgressIndicator(),
    ));

    //make sure passwords match
    if(yourpasswordController.text !=confirmpasswordController.text){
      //pop loading circle
      Navigator.pop(context);
      //show error message to user
      showError("Passwords don't match");

      return;
    }
    //try creating the user
    try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailnameController.text.trim(),
        password: yourpasswordController.text.trim(),
    );
    //pop loading circle once account is created
    if(mounted) Navigator.pop(context);
    }

    on FirebaseAuthException catch (e) {
      //pop loading circle
      if (mounted) Navigator.pop(context);
      //show error message
      showError(e.message ?? "An error occurred");
    }


  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Center(
            child: Column(
                children: [
            //logo
            Padding(
            padding: const EdgeInsets.all(1.0),
            child: Image.asset("lib/images/fresh.png",
              width: 300,
              height: 240,),


          ),
          //text
                  SizedBox(height: 30,),

          Text(
            'PIGA LUKU!!',
            style: GoogleFonts.barlow(
              fontSize: 46,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              color:  const Color(0xFF1E7A2F),
              height: 1.0,
              letterSpacing: 1,
            ),),
          SizedBox(height: 24,),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Text(
              'Your dream Sneakers awaits you!!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,

              ),
              textAlign: TextAlign.center ,

            ),
          ),
          //user name textfield

          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 20,vertical: 10),
            child: MyTextfield(
              hintText: "Enter Your Full Names",
              controller:  fullnameController,
              obscureText: false,
            ),
          ),
          //password text field
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 20,vertical: 10),
            child: MyTextfield(
              controller: emailnameController,
              hintText: 'Enter Your Email @.com',
              obscureText: false,),
          ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20,vertical: 10),
                    child: MyTextfield(
                      controller: yourpasswordController,
                      hintText: 'Enter your Password',
                      obscureText: true,),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20,vertical: 10),
                    child: MyTextfield(
                      controller: confirmpasswordController,
                      hintText: 'Confirm your Password',
                      obscureText: true,),

                  ),
                  SizedBox(height: 15,),
                  MyButton(onTap: signupUser),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already a member?"),
                      SizedBox(width: 8),
                      GestureDetector(
                          onTap: widget.onTap,
                          child: Text(
                          "Login", style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E7A2F),
                        )),
                      ),
                    ],
                  ),



    ]))));
  }
}
