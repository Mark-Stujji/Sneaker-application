import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sneakers_ke/components/google_button.dart';
import 'package:sneakers_ke/components/my_button.dart';
import 'package:sneakers_ke/components/my_textfield.dart';
import 'package:sneakers_ke/pages/sign_up_page.dart';
class LoginPage extends StatefulWidget {
  final VoidCallback onTap;

   LoginPage({super.key, required this.onTap});




  @override
  State<LoginPage> createState() => _LoginPageState(
  );
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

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

  // ── Log the user in ──
  void loginUser() async {
    // show loading circle
    showDialog(
      context: context,
      builder: (context) => Center(child: CircularProgressIndicator()),
    );

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      // pop loading circle
      if (mounted) Navigator.pop(context);

    } on FirebaseAuthException catch (e) {
      // pop loading circle
      if (mounted) Navigator.pop(context);
      //throwing password and email errors

      String message;
      switch (e.code) {
        case 'invalid-credential':
        case 'user-not-found':
        case 'wrong-password':
          message = "Incorrect email or password";
          break;
        case 'invalid-email':
          message = "Please enter a valid email address";
          break;
        case 'user-disabled':
          message = "This account has been disabled";
          break;
        case 'too-many-requests':
          message = "Too many attempts. Please try again later";
          break;
        default:
          message = "Something went wrong. Please try again";
      }

      showError(message);
    } catch (e) {
      // pop loading circle
      if (mounted) Navigator.pop(context);
      print("LOGIN ERROR: $e");
      showError("Something went wrong. Please try again.");
    }
  } void loginWithGoogle() async {
    // show loading circle
    showDialog(
      context: context,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // Trigger the interactive Google Authentication flow
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      // If the user cancels the pop-up, just remove the spinner
      if (googleUser == null) {
        if (mounted) Navigator.pop(context);
        return;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential for Firebase
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the credential
      await FirebaseAuth.instance.signInWithCredential(credential);

      // pop loading circle
      if (mounted) Navigator.pop(context);
    } catch (e) {
      // pop loading circle
      if (mounted) Navigator.pop(context);
      // show error
      showError(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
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
                  'Brand new sneakers and custom kicks made with premium quality.',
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
                  hintText: "Email",
                  controller:  emailController,
                  obscureText: false,
                ),
              ),
              //password text field
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20,vertical: 10),
                child: MyTextfield(
                  controller: passwordController,
                  hintText: 'Enter your Password',
                  obscureText: true,),
              ),
              //forgot password
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 25.0),
                    child: Text("Forgot Password?",
                      style: TextStyle(color: Color(0xFF1E7A2F),),),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              //sign in button
              MyButton(onTap: loginUser,),

              SizedBox(height: 20,),

              //or continue with
             Row(
               children: [
                 Expanded(
                     child: Divider(
                       thickness: 0.1,
                     )),
                 Text("Or Continue with",style: TextStyle(color: Color(0xFF1E7A2F),),),
                 Expanded(
                     child: Divider(
                       thickness: 0.1,
                     )),

               ],

             ),
              SizedBox(height: 20,),
              //google
              GoogleButton(onTap: loginWithGoogle,),
              SizedBox(height: 20,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Not a Member?",style: TextStyle(fontSize: 18),),
                  SizedBox(width: 8,),
                  GestureDetector(
                    onTap: (){
                      print("REGISTER TAPPED");
                      widget.onTap();
                    },
                    child: Text("Register",style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E7A2F,)
                    ),
                    ),
                  ),
                ]
              )

              //not a member register password

            ],

          ),
        ),
      ),
    );
  }
}
