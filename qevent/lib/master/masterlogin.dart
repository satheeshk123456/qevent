import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qevent/Detials/Home.dart';
import 'package:qevent/customs/index.dart';
import 'package:qevent/master/master%20home.dart';
import 'package:qevent/master/masterlogin.dart';
import 'package:qevent/screen/theme.dart';
import 'package:qevent/utils/utils.dart';
import 'package:qevent/screen/signup.dart';
import 'package:qevent/screen/forgot_password_screen.dart';

class masterlogin extends StatefulWidget {
  // final String randomId; // Declare randomId as a parameter in the constructor

  // const masterlogin({Key? key, required this.randomId}) : super(key: key);

  @override
  State<masterlogin> createState() => masterloginState();
}

class masterloginState extends State<masterlogin> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  Object get gmaill => 'satheesh@gmail.com';
  Object get gmail2 => 'farook@gmail.com';

  Future<void> userValidation() async {
    // String randomid = widget.randomId;
    if (_formKey.currentState!.validate()) {
      String email = emailController.text.trim();
      String password = passwordController.text.trim();

      try {
        setState(() {
          _isLoading = true;
        });

        UserCredential? userCredential =
            await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );

        setState(() {
          _isLoading = false;
        });

        // Pass randomId to Home1
        if (userCredential != null && userCredential.user != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Home2()),
          );
        }
      } on FirebaseAuthException catch (e) {
        setState(() {
          _isLoading = false;
        });

        if (e.code == 'user-not-found' || e.code == 'wrong-password') {
          Utils.displaySnackBar(context, 'Invalid email or password');
        } else {
          Utils.displaySnackBar(context, 'Error: ${e.message}');
        }
      } catch (e) {
        Utils.displaySnackBar(context, 'Error: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 13, 38, 24),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          color: Colors.white,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: appBackgroundGradient,
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'asset/images/logos4.png',
                      width: 150,
                      height: 150,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Master Login',
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.bold,
                        fontSize: 35.0,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Enter your email',

                        labelStyle:
                            TextStyle(color: Colors.white), // Label text color
                        prefixStyle: TextStyle(color: Colors.white),

                        prefixIcon: Icon(Icons.email),
                      ),
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value != gmaill && value != gmail2) {
                          return 'Please enter valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        prefixIcon: Icon(Icons.lock),
                        labelStyle: TextStyle(color: Colors.white),
                      ),
                      style: TextStyle(color: Colors.white),
                      validator: (value) {
                        if (value == null || value!.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: userValidation,
                      child: Text('Login'),
                    ),
                    if (_isLoading) CircularProgressIndicator(),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Text(
                        //   "Don't have an account? ",
                        //   style: TextStyle(color: Colors.white54),
                        // ),
                        // TextButton(
                        //   onPressed: () {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(
                        //         builder: (context) => SignupScreen(),
                        //       ),
                        //     );
                        //   },
                        //   child: Text('Sign Up'),
                        // ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // TextButton(
                    //     onPressed: () {
                    //       Navigator.push(
                    //           context,
                    //           MaterialPageRoute(
                    //               builder: (context) => masterlogin()));
                    //     },
                    //     child: Text("Master Login?",
                    //         style: TextStyle(
                    //           color: Colors.white,
                    //         ),
                    //         textAlign: TextAlign.start))
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
