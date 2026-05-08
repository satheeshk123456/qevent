// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Firebase Example',
//       home: LoginPage(),
//     );
//   }
// }

// class LoginPage extends StatelessWidget {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   void _signIn(BuildContext context) async {
//     try {
//       // Sign in anonymously
//       UserCredential? userCredential = await _auth.signInAnonymously();
//       if (userCredential != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//               builder: (context) => DetailViewPage(user: userCredential.user)),
//         );
//       }
//     } catch (e) {
//       print("Failed to sign in: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Login'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () => _signIn(context),
//           child: Text('Sign In Anonymously'),
//         ),
//       ),
//     );
//   }
// }

// class DetailViewPage extends StatelessWidget {
//   final User? user;

//   DetailViewPage({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Stored Details'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.add),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => EnterDetailPage(user: user)),
//               );
//             },
//           ),
//         ],
//       ),
//       body: StreamBuilder(
//         stream: FirebaseFirestore.instance
//             .collection('user_details')
//             .doc(user!.uid)
//             .snapshots(),
//         builder:
//             (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
//           if (!snapshot.hasData || !snapshot.data!.exists) {
//             return Center(
//               child: Text('No details found.'),
//             );
//           }
//           var detail = snapshot.data!.get('detail');
//           return Center(
//             child: Text('Detail: $detail'),
//           );
//         },
//       ),
//     );
//   }
// }

// class EnterDetailPage extends StatelessWidget {
//   final User? user;
//   final TextEditingController _detailController = TextEditingController();

//   EnterDetailPage({required this.user});

//   void _addDetail(BuildContext context) async {
//     try {
//       // Add user's detail to Firestore under a unique identifier (user UID)
//       await FirebaseFirestore.instance
//           .collection('user_details')
//           .doc(user!.uid)
//           .set({
//         'detail': _detailController.text,
//       });
//       Navigator.pop(context); // Close EnterDetailPage
//       Navigator.pop(context); // Close DetailViewPage
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => DetailViewPage(user: user)),
//       );
//     } catch (e) {
//       print("Failed to add detail: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Enter Detail'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             TextField(
//               controller: _detailController,
//               decoration: InputDecoration(
//                 hintText: 'Enter your detail',
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () => _addDetail(context),
//               child: Text('Submit Detail'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:qevent/Detials/Home.dart';
// // import 'package:qevent/customs/index.dart';
// // import 'package:qevent/master/masterlogin.dart';
// // import 'package:qevent/screen/theme.dart';
// // import 'package:qevent/utils/utils.dart';
// // import 'package:qevent/screen/signup.dart';
// // import 'package:qevent/screen/forgot_password_screen.dart';

// // class LoginScreen extends StatefulWidget {
// //   // final String randomId; // Declare randomId as a parameter in the constructor

// //   // const LoginScreen({Key? key, required this.randomId}) : super(key: key);

// //   @override
// //   State<LoginScreen> createState() => _LoginScreenState();
// // }

// // class _LoginScreenState extends State<LoginScreen> {
// //   TextEditingController emailController = TextEditingController();
// //   TextEditingController passwordController = TextEditingController();
// //   final _formKey = GlobalKey<FormState>();
// //   bool _isLoading = false;

// //   Future<void> userValidation() async {
// //     // String randomid = widget.randomId;
// //     if (_formKey.currentState!.validate()) {
// //       String email = emailController.text.trim();
// //       String password = passwordController.text.trim();

// //       try {
// //         setState(() {
// //           _isLoading = true;
// //         });

// //         UserCredential? userCredential =
// //             await FirebaseAuth.instance.signInWithEmailAndPassword(
// //           email: email,
// //           password: password,
// //         );

// //         setState(() {
// //           _isLoading = false;
// //         });

// //         // Pass randomId to Home1
// //         if (userCredential != null && userCredential.user != null) {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //                 builder: (context) => Home1(user: userCredential.user!)),
// //           );
// //         }
// //       } on FirebaseAuthException catch (e) {
// //         setState(() {
// //           _isLoading = false;
// //         });

// //         if (e.code == 'user-not-found' || e.code == 'wrong-password') {
// //           Utils.displaySnackBar(context, 'Invalid email or password');
// //         } else {
// //           Utils.displaySnackBar(context, 'Error: ${e.message}');
// //         }
// //       } catch (e) {
// //         Utils.displaySnackBar(context, 'Error: $e');
// //       }
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Container(
// //         decoration: BoxDecoration(
// //           gradient: appBackgroundGradient,
// //         ),
// //         child: Center(
// //           child: SingleChildScrollView(
// //             child: Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 20),
// //               child: Form(
// //                 key: _formKey,
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     Image.asset(
// //                       'asset/images/logos.png',
// //                       width: 150,
// //                       height: 150,
// //                     ),
// //                     const SizedBox(height: 20),
// //                     Text(
// //                       'Login',
// //                       style: GoogleFonts.montserrat(
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: 35.0,
// //                         color: Colors.white,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 20),
// //                     TextFormField(
// //                       controller: emailController,
// //                       keyboardType: TextInputType.emailAddress,
// //                       decoration: InputDecoration(
// //                         labelText: 'Email',
// //                         hintText: 'Enter your email',

// //                         labelStyle:
// //                             TextStyle(color: Colors.white), // Label text color
// //                         prefixStyle: TextStyle(color: Colors.white),

// //                         prefixIcon: Icon(Icons.email),
// //                       ),
// //                       style: TextStyle(color: Colors.white),
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Please enter your email';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                     const SizedBox(height: 20),
// //                     TextFormField(
// //                       controller: passwordController,
// //                       keyboardType: TextInputType.visiblePassword,
// //                       obscureText: true,
// //                       decoration: InputDecoration(
// //                         labelText: 'Password',
// //                         hintText: 'Enter your password',
// //                         prefixIcon: Icon(Icons.lock),
// //                         labelStyle: TextStyle(color: Colors.white),
// //                       ),
// //                       style: TextStyle(color: Colors.white),
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Please enter your password';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                     const SizedBox(height: 20),
// //                     ElevatedButton(
// //                       onPressed: userValidation,
// //                       child: Text('Login'),
// //                     ),
// //                     if (_isLoading) CircularProgressIndicator(),
// //                     const SizedBox(height: 20),
// //                     Row(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         Text(
// //                           "Don't have an account? ",
// //                           style: TextStyle(color: Colors.white54),
// //                         ),
// //                         TextButton(
// //                           onPressed: () {
// //                             Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                 builder: (context) => SignupScreen(),
// //                               ),
// //                             );
// //                           },
// //                           child: Text('Sign Up'),
// //                         ),
// //                       ],
// //                     ),
// //                     SizedBox(
// //                       height: 20,
// //                     ),
// //                     TextButton(
// //                         onPressed: () {
// //                           Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                   builder: (context) => masterlogin()));
// //                         },
// //                         child: Text("Master Login?",
// //                             style: TextStyle(
// //                               color: Colors.white,
// //                             ),
// //                             textAlign: TextAlign.start))
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// Widget allCustomerDetails() {
//   var user = widget.user;
//   return StreamBuilder<DocumentSnapshot>(
//       stream: FirebaseFirestore.instance
//           .collection('user_details')
//           .doc(user!.uid)
//           .snapshots(),
//       builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
//         if (snapshot.hasData) {
//           DocumentSnapshot<Object?>? ds = snapshot.data;
//           return ListView.builder(
//               itemCount: 1,
//               itemBuilder: (context, index) {
//                 return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 4.0),
//                     child: Container(
//                         decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(8),
//                             gradient: LinearGradient(colors: [
//                               Color.fromARGB(255, 27, 159, 32),
//                               Colors.black
//                             ])),
//                         child: ListTile(
//                             dense: true,
//                             contentPadding: EdgeInsets.all(10),
//                             title: Column(children: [
//                               Center(
//                                 child: Text(
//                                   ds?["eventname"],
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 35,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["username"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["eventdate"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["phonenumber"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["Location"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["UPI no"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Text(
//                                     ds?["date"],
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               // Add other Text widgets here...
//                             ]))));
//               });
//         } else {}
//         return Center(child: Text("No data available"));
//       });
// }
// Widget allCustomerDetails() {
//     var user = widget.user;
//     return StreamBuilder<DocumentSnapshot>(
//       stream: FirebaseFirestore.instance
//           .collection('user_details')
//           .doc(user!.uid)
//           .snapshots(),
//       builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           // Show a loading indicator while data is being fetched
//           return Center(child: CircularProgressIndicator());
//         } else if (snapshot.connectionState == ConnectionState.done) {
//           if (snapshot.hasData) {
//             DocumentSnapshot<Object?>? ds = snapshot.data;
//             return ListView.builder(
//               itemCount: 1,
//               itemBuilder: (context, index) {
//                 return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 4.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                           gradient: LinearGradient(colors: [
//                             Color.fromARGB(255, 27, 159, 32),
//                             Colors.black
//                           ])),
//                       child: ListTile(
//                         dense: true,
//                         contentPadding: EdgeInsets.all(10),
//                         title: Column(
//                           children: [
//                             Center(
//                               child: Text(
//                                 ds?["eventname"],
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 35,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["username"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["eventdate"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["phonenumber"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["Location"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["UPI no"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   ds?["date"],
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             // Add other Text widgets here...
//                           ],
//                         ),
//                         subtitle: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 SizedBox(width: 8),
//                                 ElevatedButton(
//                                   onPressed: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 viewfile(ds?["id"])));
//                                     // Add functionality for your button
//                                   },
//                                   child: Text("View File"),
//                                   style: ButtonStyle(
//                                     backgroundColor:
//                                         MaterialStateProperty.all<Color>(
//                                       Color.fromARGB(255, 13, 38, 26),
//                                     ),
//                                     foregroundColor:
//                                         MaterialStateProperty.all<Color>(
//                                       Color.fromARGB(255, 254, 255, 254),
//                                     ),
//                                   ),
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     if (ds?['selec'] == 'ok') {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) => circle()),
//                                       );
//                                     } else {
//                                       Fluttertoast.showToast(
//                                         msg: "not accepted",
//                                         toastLength: Toast.LENGTH_SHORT,
//                                         gravity: ToastGravity.BOTTOM,
//                                         timeInSecForIosWeb: 1,
//                                         backgroundColor: Colors.red,
//                                         textColor: Colors.white,
//                                         fontSize: 16.0,
//                                       );
//                                     }
//                                   },
//                                   icon: Icon(Icons.one_k_plus),
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     nameController.text = ds?["username"];
//                                     eventDateController.text = ds?['eventdate'];
//                                     phoneNumberController.text =
//                                         ds?['phonenumber'];
//                                     locationController.text = ds?['Location'];
//                                     eventNameController.text = ds?['eventname'];
//                                     upiNoController.text = ds?['UPI no'];
//                                     dateController.text = ds?['date'];

//                                     editCustomerDetail(ds?['id']);
//                                   },
//                                   icon: Icon(Icons.edit),
//                                   color: Color.fromARGB(255, 13, 38, 26),
//                                   iconSize: 20,
//                                 ),
//                                 IconButton(
//                                   onPressed: () {
//                                     showDialog(
//                                       context: context,
//                                       builder: (BuildContext context) {
//                                         return AlertDialog(
//                                           title: Text("Upload File"),
//                                           content: Text(
//                                               "Do you want to upload the file?"),
//                                           actions: <Widget>[
//                                             TextButton(
//                                               onPressed: () {
//                                                 DatabaseMethod()
//                                                     .pickAndSaveFile(ds?["id"]);
//                                                 Navigator.of(context).pop();
//                                               },
//                                               child: Text("Upload"),
//                                             ),
//                                             TextButton(
//                                               onPressed: () {
//                                                 Navigator.of(context).pop();
//                                               },
//                                               child: Text("Cancel"),
//                                             ),
//                                           ],
//                                         );
//                                       },
//                                     );
//                                   },
//                                   icon: Icon(Icons.upload_file),
//                                   color: Color.fromARGB(255, 13, 38, 26),
//                                 ),
//                                 IconButton(
//                                   onPressed: () async {
//                                     await DatabaseMethod()
//                                         .deletecustomer(ds?["id"]);
//                                   },
//                                   icon: Icon(Icons.delete),
//                                   color: Colors.red,
//                                   iconSize: 20,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [],
//                         ),
//                       ),
//                     ));
//               },
//             );
//           } else {
//             // Show a message when the snapshot has no data
//             return Center(child: Text("No data available"));
//           }
//         } else {
//           // Handle other connection states if necessary
//           return Center(child: Text("No Data use add Button To add Details"));
//         }
//       },
//     );
//   }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:qevent/Detials/email.dart';
import 'package:qevent/Detials/viewfile.dart';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:qevent/Detials/customer.dart';
import 'package:qevent/Detials/view1.dart';
import 'package:qevent/oknext/circledetail.dart';
import 'package:qevent/screen/theme.dart';
import 'package:qevent/service/database.dart';

import 'package:qevent/Detials/Home.dart';

import 'package:random_string/random_string.dart';

class Home1 extends StatefulWidget {
  final User user;
  Home1({required this.user});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  TextEditingController nameController = TextEditingController();
  TextEditingController eventNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController upiNoController = TextEditingController();
  TextEditingController eventDateController = TextEditingController();

  Stream<DocumentSnapshot>? customerStream;

  get user => widget.user;

  getOnTheLoad() async {
    var userCredential;
    customerStream = FirebaseFirestore.instance
        .collection('user_details')
        .doc(user!.uid)
        .snapshots();
    setState(() {});
  }

  @override
  void initState() {
    getOnTheLoad();
    super.initState();
  }

  Widget allCustomerDetails() {
    var user = widget.user;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('user_details')
          .doc(user!.uid)
          .snapshots(),
      builder: (context, AsyncSnapshot<DocumentSnapshot> snapshot) {
        if (snapshot.hasData) {
          DocumentSnapshot<Object?>? ds = snapshot.data;
          return ListView.builder(
            itemCount: 1,
            itemBuilder: (context, index) {
              return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: LinearGradient(colors: [
                          Color.fromARGB(255, 27, 159, 32),
                          Colors.black
                        ])),
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.all(10),
                      title: Column(
                        children: [
                          Center(
                            child: Text(
                              ds?["eventname"],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 35,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["username"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["eventdate"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["phonenumber"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["Location"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["UPI no"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                ds?["date"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              viewfile(ds?["id"])));
                                  // Add functionality for your button
                                },
                                child: Text("View File"),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                    Color.fromARGB(255, 13, 38, 26),
                                  ),
                                  foregroundColor:
                                      MaterialStateProperty.all<Color>(
                                    Color.fromARGB(255, 254, 255, 254),
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  if (ds?['selec'] == 'ok') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => circle()),
                                    );
                                  } else {
                                    Fluttertoast.showToast(
                                      msg: "not accepted",
                                      toastLength: Toast.LENGTH_SHORT,
                                      gravity: ToastGravity.BOTTOM,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0,
                                    );
                                  }
                                },
                                icon: Icon(Icons.one_k_plus),
                              ),
                              IconButton(
                                onPressed: () {
                                  nameController.text = ds?["username"];
                                  eventDateController.text = ds?['eventdate'];
                                  phoneNumberController.text =
                                      ds?['phonenumber'];
                                  locationController.text = ds?['Location'];
                                  eventNameController.text = ds?['eventname'];
                                  upiNoController.text = ds?['UPI no'];
                                  dateController.text = ds?['date'];

                                  editCustomerDetail(ds?['id']);
                                },
                                icon: Icon(Icons.edit),
                                color: Color.fromARGB(255, 13, 38, 26),
                                iconSize: 20,
                              ),
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: Text("Upload File"),
                                        content: Text(
                                            "Do you want to upload the file?"),
                                        actions: <Widget>[
                                          TextButton(
                                            onPressed: () {
                                              DatabaseMethod()
                                                  .pickAndSaveFile(ds?["id"]);
                                              Navigator.of(context).pop();
                                            },
                                            child: Text("Upload"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text("Cancel"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.upload_file),
                                color: Color.fromARGB(255, 13, 38, 26),
                              ),
                              IconButton(
                                onPressed: () async {
                                  await DatabaseMethod()
                                      .deletecustomer(ds?["id"]);
                                },
                                icon: Icon(Icons.delete),
                                color: Colors.red,
                                iconSize: 20,
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [],
                      ),
                    ),
                  ));
            },
          );
        } else {
          return Center(child: Text("No data available"));
        }
      },
    );
  }

  Widget buildDetailRow(String label, String value) {
    return Text(
      "$label: $value",
      style: TextStyle(
        color: Colors.black,
        fontSize: 14,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Your existing background color
      // Add additional color stops as needed

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserDetailsForm(user: user),
            ),
          );
        },
        child: Icon(
          Icons.add,
        ),
      ),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 7, 33, 13),
        title: Text(
          "Customer Details",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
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
      body:
          Container(margin: EdgeInsets.all(10.0), child: allCustomerDetails()),
    );
  }

  Future editCustomerDetail(String id) => showDialog(
        barrierDismissible: true,
        barrierColor: Colors.black38,
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Edit Customer Details"),
          backgroundColor: Color.fromARGB(255, 202, 244, 207),
          content: SingleChildScrollView(
            child: Column(
              children: [
                buildTextField(nameController, "Username"),
                buildTextField(eventDateController, "Event Date"),
                buildTextField(eventNameController, "Event Name"),
                buildTextField(phoneNumberController, "Phone Number"),
                buildTextField(dateController, "Date"),
                buildTextField(locationController, "Location"),
                buildTextField(upiNoController, "UPI no"),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        Map<String, dynamic> updateInfo = {
                          "username": nameController.text,
                          "eventdate": eventDateController.text,
                          "phonenumber": phoneNumberController.text,
                          "eventname": eventNameController.text,
                          "UPI no": upiNoController.text,
                          "date": dateController.text,
                          "Location": locationController.text,
                          "id": id,
                        };
                        await DatabaseMethod()
                            .updatecustomer(id, updateInfo)
                            .then((value) {
                          Navigator.pop(context);
                        });
                      },
                      child: Text("update"),
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          Color.fromARGB(255, 13, 38, 26),
                        ),
                        foregroundColor: MaterialStateProperty.all<Color>(
                          Color.fromARGB(255, 150, 208, 176),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("cancel"),
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(
                          Color.fromARGB(255, 13, 38, 26),
                        ),
                        foregroundColor: MaterialStateProperty.all<Color>(
                          Color.fromARGB(255, 150, 208, 176),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

  Widget buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
