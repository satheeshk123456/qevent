// // // import 'dart:math';
// // // import 'package:flutter/material.dart';
// // // import 'package:qevent/screen/theme.dart';

// // // class DashboardScreen extends StatefulWidget {
// // //   @override
// // //   _DashboardScreenState createState() => _DashboardScreenState();
// // // }

// // // class _DashboardScreenState extends State<DashboardScreen> {
// // //   int progressCard1 = 0;
// // //   int progressCard2 = 0;
// // //   int progressCard3 = 0;
// // //   int limitCard1 = 100;
// // //   int limitCard2 = 500;
// // //   int limitCard3 = 300;
// // //   Color ring1Color = Colors.green;
// // //   Color ring2Color = const Color.fromARGB(255, 247, 165, 42);
// // //   Color ring3Color = Colors.blue;
// // //   double shadeOpacity = 0.5;

// // //   void incrementProgressCard1() {
// // //     if (progressCard1 < limitCard1) {
// // //       setState(() {
// // //         progressCard1 += 10;
// // //         ring1Color = Colors.green;
// // //       });
// // //     }
// // //   }

// // //   void incrementProgressCard2() {
// // //     if (progressCard2 < limitCard2) {
// // //       setState(() {
// // //         progressCard2 += 10;
// // //         ring2Color = const Color.fromARGB(255, 247, 165, 42);
// // //       });
// // //     }
// // //   }

// // //   void incrementProgressCard3() {
// // //     if (progressCard3 < limitCard3) {
// // //       setState(() {
// // //         progressCard3 += 10;
// // //         ring3Color = Colors.blue;
// // //       });
// // //     }
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         leading: IconButton(
// // //           icon: Icon(
// // //             Icons.arrow_back,
// // //           ),
// // //           onPressed: () {
// // //             Navigator.pop(context);
// // //           },
// // //           color: Colors.white,
// // //         ),
// // //         title: const Text(
// // //           'Dashboard',
// // //           style: TextStyle(color: Colors.white),
// // //         ),
// // //         backgroundColor: appBarTheme.backgroundColor,
// // //       ),
// // //       body: Center(
// // //         child: SingleChildScrollView(
// // //           child: Column(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               Card(
// // //                 elevation: 8,
// // //                 shape: RoundedRectangleBorder(
// // //                   borderRadius: BorderRadius.circular(20),
// // //                 ),
// // //                 child: Container(
// // //                   width: 370,
// // //                   decoration: BoxDecoration(
// // //                       color: Colors.white,
// // //                       borderRadius: BorderRadius.circular(20),
// // //                       gradient: appBackgroundGradient),
// // //                   padding: const EdgeInsets.all(20),
// // //                   child: Column(
// // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // //                     children: [
// // //                       Row(
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //                         children: [
// // //                           CustomPaint(
// // //                             painter: StackedRingProgressBar(
// // //                               progressCard1: progressCard1,
// // //                               limitCard1: limitCard1,
// // //                               progressCard2: progressCard2,
// // //                               limitCard2: limitCard2,
// // //                               progressCard3: progressCard3,
// // //                               limitCard3: limitCard3,
// // //                               ring1Color: ring1Color,
// // //                               ring2Color: ring2Color,
// // //                               ring3Color: ring3Color,
// // //                               shadeOpacity: shadeOpacity,
// // //                             ),
// // //                             size: const Size(330, 240),
// // //                           ),
// // //                         ],
// // //                       ),
// // //                       const SizedBox(height: 30),
// // //                       Column(
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //                         children: [
// // //                           _buildLabelWithColorIndicator(
// // //                             color: Colors.green,
// // //                             title: 'Invited',
// // //                             progress: progressCard1,
// // //                             limit: limitCard1,
// // //                           ),
// // //                           _buildLabelWithColorIndicator(
// // //                             color: const Color.fromARGB(255, 247, 165, 42),
// // //                             title: 'Extra Attended',
// // //                             progress: progressCard2,
// // //                             limit: limitCard2,
// // //                           ),
// // //                           _buildLabelWithColorIndicator(
// // //                             color: Colors.blue,
// // //                             title: 'Money Transferred',
// // //                             progress: progressCard3,
// // //                             limit: limitCard3,
// // //                           ),
// // //                         ],
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 20),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildLabelWithColorIndicator({
// // //     required Color color,
// // //     required String title,
// // //     required int progress,
// // //     required int limit,
// // //   }) {
// // //     return Padding(
// // //       padding: const EdgeInsets.symmetric(vertical: 8.0),
// // //       child: Row(
// // //         children: [
// // //           Container(
// // //             width: 10,
// // //             height: 10,
// // //             decoration: BoxDecoration(
// // //               shape: BoxShape.circle,
// // //               color: color,
// // //             ),
// // //           ),
// // //           const SizedBox(width: 10),
// // //           Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               Text(
// // //                 title,
// // //                 style: const TextStyle(
// // //                     fontSize: 18,
// // //                     fontWeight: FontWeight.bold,
// // //                     color: Colors.white),
// // //               ),
// // //               Text(
// // //                 '$progress / $limit',
// // //                 style: const TextStyle(fontSize: 12, color: Colors.white),
// // //               ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }

// // // class StackedRingProgressBar extends CustomPainter {
// // //   final int progressCard1;
// // //   final int limitCard1;
// // //   final int progressCard2;
// // //   final int limitCard2;
// // //   final int progressCard3;
// // //   final int limitCard3;
// // //   final Color ring1Color;
// // //   final Color ring2Color;
// // //   final Color ring3Color;
// // //   final double shadeOpacity;

// // //   StackedRingProgressBar({
// // //     required this.progressCard1,
// // //     required this.limitCard1,
// // //     required this.progressCard2,
// // //     required this.limitCard2,
// // //     required this.progressCard3,
// // //     required this.limitCard3,
// // //     required this.ring1Color,
// // //     required this.ring2Color,
// // //     required this.ring3Color,
// // //     required this.shadeOpacity,
// // //   });

// // //   @override
// // //   void paint(Canvas canvas, Size size) {
// // //     double outerRadius = min(size.width, size.height) / 2;
// // //     double innerRadius = outerRadius - 25;
// // //     double innerInnerRadius = innerRadius - 25;

// // //     drawShadedArc(
// // //       canvas,
// // //       size,
// // //       progressCard1,
// // //       limitCard1,
// // //       outerRadius,
// // //       ring1Color,
// // //       shadeOpacity,
// // //     );

// // //     drawShadedArc(
// // //       canvas,
// // //       size,
// // //       progressCard2,
// // //       limitCard2,
// // //       innerRadius,
// // //       ring2Color,
// // //       shadeOpacity,
// // //     );

// // //     drawShadedArc(
// // //       canvas,
// // //       size,
// // //       progressCard3,
// // //       limitCard3,
// // //       innerInnerRadius,
// // //       ring3Color,
// // //       shadeOpacity,
// // //     );
// // //   }

// // //   void drawShadedArc(Canvas canvas, Size size, int progress, int limit,
// // //       double radius, Color color, double opacity) {
// // //     double angle = 2 * pi * (progress / limit);

// // //     Paint darkShadePaint = Paint()
// // //       ..color = color.withOpacity(opacity * 0.2)
// // //       ..style = PaintingStyle.stroke
// // //       ..strokeWidth = 20
// // //       ..strokeCap = StrokeCap.round;

// // //     canvas.drawArc(
// // //       Rect.fromCircle(
// // //         center: Offset(size.width / 2, size.height / 2),
// // //         radius: radius,
// // //       ),
// // //       pi / 2,
// // //       angle,
// // //       false,
// // //       darkShadePaint,
// // //     );

// // //     Paint lightShadePaint = Paint()
// // //       ..color = color.withOpacity(opacity * 0.5)
// // //       ..style = PaintingStyle.stroke
// // //       ..strokeWidth = 20
// // //       ..strokeCap = StrokeCap.round;

// // //     canvas.drawArc(
// // //       Rect.fromCircle(
// // //         center: Offset(size.width / 2, size.height / 2),
// // //         radius: radius,
// // //       ),
// // //       pi / 2 + angle,
// // //       2 * pi - angle,
// // //       false,
// // //       lightShadePaint,
// // //     );

// // //     Paint progressPaint = Paint()
// // //       ..color = color
// // //       ..style = PaintingStyle.stroke
// // //       ..strokeWidth = 20
// // //       ..strokeCap = StrokeCap.round;

// // //     canvas.drawArc(
// // //       Rect.fromCircle(
// // //         center: Offset(size.width / 2, size.height / 2),
// // //         radius: radius,
// // //       ),
// // //       pi / 2,
// // //       angle,
// // //       false,
// // //       progressPaint,
// // //     );
// // //   }

// // //   @override
// // //   bool shouldRepaint(covariant CustomPainter oldDelegate) {
// // //     return true;
// // //   }
// // // }
// // import 'dart:async';
// // import 'dart:math';
// // import 'package:flutter/material.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:qevent/screen/theme.dart';

// // class DashboardScreen extends StatefulWidget {
// //   @override
// //   _DashboardScreenState createState() => _DashboardScreenState();
// // }

// // class _DashboardScreenState extends State<DashboardScreen> {
// //   int progressCard1 = 0;
// //   int progressCard2 = 0;
// //   int progressCard3 = 0;
// //   int limitCard1 = 100;
// //   int limitCard2 = 500;
// //   int limitCard3 = 300;
// //   Color ring1Color = Colors.green;
// //   Color ring2Color = const Color.fromARGB(255, 247, 165, 42);
// //   Color ring3Color = Colors.blue;
// //   double shadeOpacity = 0.5;

// //   // Firestore instance
// //   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// //   @override
// //   void initState() {
// //     super.initState();
// //     // Start listening for changes to the Firestore document
// //     _startListeningToFirestore();
// //   }

// //   // Function to start listening to Firestore
// //   void _startListeningToFirestore() {
// //     // Stream for listening to changes in the Firestore document
// //     Stream<DocumentSnapshot> docStream = _firestore.collection('k').doc('3232').snapshots();

// //     // Listen to the stream
// //     docStream.listen((DocumentSnapshot snapshot) {
// //       // Get the value of the counter field from the document
// //       int counterValue = snapshot.data()?['counter'] ?? 0;
// //       // Update progressCard1 with the value of the counter
// //       setState(() {
// //         progressCard1 = counterValue;
// //       });
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         leading: IconButton(
// //           icon: Icon(
// //             Icons.arrow_back,
// //           ),
// //           onPressed: () {
// //             Navigator.pop(context);
// //           },
// //           color: Colors.white,
// //         ),
// //         title: const Text(
// //           'Dashboard',
// //           style: TextStyle(color: Colors.white),
// //         ),
// //         backgroundColor: appBarTheme.backgroundColor,
// //       ),
// //       body: Center(
// //         child: SingleChildScrollView(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Card(
// //                 elevation: 8,
// //                 shape: RoundedRectangleBorder(
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: Container(
// //                   width: 370,
// //                   decoration: BoxDecoration(
// //                       color: Colors.white,
// //                       borderRadius: BorderRadius.circular(20),
// //                       gradient: appBackgroundGradient),
// //                   padding: const EdgeInsets.all(20),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Row(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           CustomPaint(
// //                             painter: StackedRingProgressBar(
// //                               progressCard1: progressCard1,
// //                               limitCard1: limitCard1,
// //                               progressCard2: progressCard2,
// //                               limitCard2: limitCard2,
// //                               progressCard3: progressCard3,
// //                               limitCard3: limitCard3,
// //                               ring1Color: ring1Color,
// //                               ring2Color: ring2Color,
// //                               ring3Color: ring3Color,
// //                               shadeOpacity: shadeOpacity,
// //                             ),
// //                             size: const Size(330, 240),
// //                           ),
// //                         ],
// //                       ),
// //                       const SizedBox(height: 30),
// //                       Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           _buildLabelWithColorIndicator(
// //                             color: Colors.green,
// //                             title: 'Invited',
// //                             progress: progressCard1,
// //                             limit: limitCard1,
// //                           ),
// //                           _buildLabelWithColorIndicator(
// //                             color: const Color.fromARGB(255, 247, 165, 42),
// //                             title: 'Extra Attended',
// //                             progress: progressCard2,
// //                             limit: limitCard2,
// //                           ),
// //                           _buildLabelWithColorIndicator(
// //                             color: Colors.blue,
// //                             title: 'Money Transferred',
// //                             progress: progressCard3,
// //                             limit: limitCard3,
// //                           ),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildLabelWithColorIndicator({
// //     required Color color,
// //     required String title,
// //     required int progress,
// //     required int limit,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8.0),
// //       child: Row(
// //         children: [
// //           Container(
// //             width: 10,
// //             height: 10,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: color,
// //             ),
// //           ),
// //           const SizedBox(width: 10),
// //           Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 title,
// //                 style: const TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.white),
// //               ),
// //               Text(
// //                 '$progress / $limit',
// //                 style: const TextStyle(fontSize: 12, color: Colors.white),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class StackedRingProgressBar extends CustomPainter {
// //   final int progressCard1;
// //   final int limitCard1;
// //   final int progressCard2;
// //   final int limitCard2;
// //   final int progressCard3;
// //   final int limitCard3;
// //   final Color ring1Color;
// //   final Color ring2Color;
// //   final Color ring3Color;
// //   final double shadeOpacity;

// //   StackedRingProgressBar({
// //     required this.progressCard1,
// //     required this.limitCard1,
// //     required this.progressCard2,
// //     required this.limitCard2,
// //     required this.progressCard3,
// //     required this.limitCard3,
// //     required this.ring1Color,
// //     required this.ring2Color,
// //     required this.ring3Color,
// //     required this.shadeOpacity,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     double outerRadius = min(size.width, size.height) / 2;
// //     double innerRadius = outerRadius - 25;
// //     double innerInnerRadius = innerRadius - 25;

// //     drawShadedArc(
// //       canvas,
// //       size,
// //       progressCard1,
// //       limitCard1,
// //       outerRadius,
// //       ring1Color,
// //       shadeOpacity,
// //     );

// //     drawShadedArc(
// //       canvas,
// //       size,
// //       progressCard2,
// //       limitCard2,
// //       innerRadius,
// //       ring2Color,
// //       shadeOpacity,
// //     );

// //     drawShadedArc(
// //       canvas,
// //       size,
// //       progressCard3,
// //       limitCard3,
// //       innerInnerRadius,
// //       ring3Color,
// //       shadeOpacity,
// //     );
// //   }

// //   void drawShadedArc(Canvas canvas, Size size, int progress, int limit,
// //       double radius, Color color, double opacity) {
// //     double angle = 2 * pi * (progress / limit);

// //     Paint darkShadePaint = Paint()
// //       ..color = color.withOpacity(opacity * 0.2)
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 20
// //       ..strokeCap = StrokeCap.round;

// //     canvas.drawArc(
// //       Rect.fromCircle(
// //         center: Offset(size.width / 2, size.height / 2),
// //         radius: radius,
// //       ),
// //       pi / 2,
// //       angle,
// //       false,
// //       darkShadePaint,
// //     );

// //     Paint lightShadePaint = Paint()
// //       ..color = color.withOpacity(opacity * 0.5)
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 20
// //       ..strokeCap = StrokeCap.round;

// //     canvas.drawArc(
// //       Rect.fromCircle(
// //         center: Offset(size.width / 2, size.height / 2),
// //         radius: radius,
// //       ),
// //       pi / 2 + angle,
// //       2 * pi - angle,
// //       false,
// //       lightShadePaint,
// //     );

// //     Paint progressPaint = Paint()
// //       ..color = color
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 20
// //       ..strokeCap = StrokeCap.round;

// //     canvas.drawArc(
// //       Rect.fromCircle(
// //         center: Offset(size.width / 2, size.height / 2),
// //         radius: radius,
// //       ),
// //       pi / 2,
// //       angle,
// //       false,
// //       progressPaint,
// //     );
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) {
// //     return true;
// //   }
// // }
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore
// import 'package:qevent/screen/theme.dart';

// class DashboardScreen extends StatefulWidget {
//   DashboardScreen(d);

//   @override
//   _DashboardScreenState createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int progressCard1 = 0;
//   int progressCard2 = 0;
//   int progressCard3 = 0;
//   int limitCard1 = 100;
//   int limitCard2 = 500;
//   int limitCard3 = 300;
//   Color ring1Color = Colors.green;
//   Color ring2Color = const Color.fromARGB(255, 247, 165, 42);
//   Color ring3Color = Colors.blue;
//   double shadeOpacity = 0.5;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize Firebase and listen to changes in the document
//     FirebaseFirestore.instance
//         .collection('counterCollection')
//         .doc('23242223')
//         .snapshots()
//         .listen((DocumentSnapshot snapshot) {
//       // Cast the returned Object to a Map<String, dynamic>
//       Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

//       // Check if data is not null and contains the 'COUNTER' field
//       int counterValue = data?['COUNTER'] ?? 0;

//       // Update progressCard1 with the value of the counter
//       setState(() {
//         progressCard1 = counterValue;
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back,
//           ),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           color: Colors.white,
//         ),
//         title: const Text(
//           'Dashboard',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: appBarTheme.backgroundColor,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Card(
//                 elevation: 8,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Container(
//                   width: 370,
//                   decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       gradient: appBackgroundGradient),
//                   padding: const EdgeInsets.all(20),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           CustomPaint(
//                             painter: StackedRingProgressBar(
//                               progressCard1: progressCard1,
//                               limitCard1: limitCard1,
//                               progressCard2: progressCard2,
//                               limitCard2: limitCard2,
//                               progressCard3: progressCard3,
//                               limitCard3: limitCard3,
//                               ring1Color: ring1Color,
//                               ring2Color: ring2Color,
//                               ring3Color: ring3Color,
//                               shadeOpacity: shadeOpacity,
//                             ),
//                             size: const Size(330, 240),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 30),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildLabelWithColorIndicator(
//                             color: Colors.green,
//                             title: 'Invited',
//                             progress: progressCard1,
//                             limit: limitCard1,
//                           ),
//                           _buildLabelWithColorIndicator(
//                             color: const Color.fromARGB(255, 247, 165, 42),
//                             title: 'Extra Attended',
//                             progress: progressCard2,
//                             limit: limitCard2,
//                           ),
//                           _buildLabelWithColorIndicator(
//                             color: Colors.blue,
//                             title: 'Money Transferred',
//                             progress: progressCard3,
//                             limit: limitCard3,
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLabelWithColorIndicator({
//     required Color color,
//     required String title,
//     required int progress,
//     required int limit,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           Container(
//             width: 10,
//             height: 10,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color,
//             ),
//           ),
//           const SizedBox(width: 10),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white),
//               ),
//               Text(
//                 '$progress / $limit',
//                 style: const TextStyle(fontSize: 12, color: Colors.white),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class StackedRingProgressBar extends CustomPainter {
//   final int progressCard1;
//   final int limitCard1;
//   final int progressCard2;
//   final int limitCard2;
//   final int progressCard3;
//   final int limitCard3;
//   final Color ring1Color;
//   final Color ring2Color;
//   final Color ring3Color;
//   final double shadeOpacity;

//   StackedRingProgressBar({
//     required this.progressCard1,
//     required this.limitCard1,
//     required this.progressCard2,
//     required this.limitCard2,
//     required this.progressCard3,
//     required this.limitCard3,
//     required this.ring1Color,
//     required this.ring2Color,
//     required this.ring3Color,
//     required this.shadeOpacity,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     double outerRadius = min(size.width, size.height) / 2;
//     double innerRadius = outerRadius - 25;
//     double innerInnerRadius = innerRadius - 25;

//     drawShadedArc(
//       canvas,
//       size,
//       progressCard1,
//       limitCard1,
//       outerRadius,
//       ring1Color,
//       shadeOpacity,
//     );

//     drawShadedArc(
//       canvas,
//       size,
//       progressCard2,
//       limitCard2,
//       innerRadius,
//       ring2Color,
//       shadeOpacity,
//     );

//     drawShadedArc(
//       canvas,
//       size,
//       progressCard3,
//       limitCard3,
//       innerInnerRadius,
//       ring3Color,
//       shadeOpacity,
//     );
//   }

//   void drawShadedArc(Canvas canvas, Size size, int progress, int limit,
//       double radius, Color color, double opacity) {
//     double angle = 2 * pi * (progress / limit);

//     Paint darkShadePaint = Paint()
//       ..color = color.withOpacity(opacity * 0.2)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 20
//       ..strokeCap = StrokeCap.round;

//     canvas.drawArc(
//       Rect.fromCircle(
//         center: Offset(size.width / 2, size.height / 2),
//         radius: radius,
//       ),
//       pi / 2,
//       angle,
//       false,
//       darkShadePaint,
//     );

//     Paint lightShadePaint = Paint()
//       ..color = color.withOpacity(opacity * 0.5)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 20
//       ..strokeCap = StrokeCap.round;

//     canvas.drawArc(
//       Rect.fromCircle(
//         center: Offset(size.width / 2, size.height / 2),
//         radius: radius,
//       ),
//       pi / 2 + angle,
//       2 * pi - angle,
//       false,
//       lightShadePaint,
//     );

//     Paint progressPaint = Paint()
//       ..color = color
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 20
//       ..strokeCap = StrokeCap.round;

//     canvas.drawArc(
//       Rect.fromCircle(
//         center: Offset(size.width / 2, size.height / 2),
//         radius: radius,
//       ),
//       pi / 2,
//       angle,
//       false,
//       progressPaint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return true;
//   }
// }
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import Firestore
import 'package:qevent/screen/theme.dart';

class DashboardScreen extends StatefulWidget {
  final String d; // Parameter d added
  DashboardScreen(this.d); // Constructor modified to accept d

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int progressCard1 = 0;
  int progressCard2 = 0;
  int progressCard3 = 0;
  int limitCard1 = 100;
  int limitCard2 = 500;
  int limitCard3 = 300;
  Color ring1Color = Colors.green;
  Color ring2Color = const Color.fromARGB(255, 247, 165, 42);
  Color ring3Color = Colors.blue;
  double shadeOpacity = 0.5;

  @override
  void initState() {
    super.initState();
    // Initialize Firebase and listen to changes in the document
    FirebaseFirestore.instance
        .collection('counter_${widget.d}') // Modified collection name
        .doc('counter')
        .snapshots()
        .listen((DocumentSnapshot snapshot) {
      // Cast the returned Object to a Map<String, dynamic>
      Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

      // Check if data is not null and contains the 'COUNTER' field
      int counterValue = data?['COUNTER'] ?? 0;

      // Update progressCard1 with the value of the counter
      setState(() {
        progressCard1 = counterValue;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          color: Colors.white,
        ),
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: appBarTheme.backgroundColor,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  width: 370,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      gradient: appBackgroundGradient),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomPaint(
                            painter: StackedRingProgressBar(
                              progressCard1: progressCard1,
                              limitCard1: limitCard1,
                              progressCard2: progressCard2,
                              limitCard2: limitCard2,
                              progressCard3: progressCard3,
                              limitCard3: limitCard3,
                              ring1Color: ring1Color,
                              ring2Color: ring2Color,
                              ring3Color: ring3Color,
                              shadeOpacity: shadeOpacity,
                            ),
                            size: const Size(300, 250),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabelWithColorIndicator(
                            color: Colors.green,
                            title: 'Invited',
                            progress: progressCard1,
                            limit: limitCard1,
                          ),
                          _buildLabelWithColorIndicator(
                            color: const Color.fromARGB(255, 247, 165, 42),
                            title: 'Extra Attended',
                            progress: progressCard2,
                            limit: limitCard2,
                          ),
                          _buildLabelWithColorIndicator(
                            color: Colors.blue,
                            title: 'Money Transferred',
                            progress: progressCard3,
                            limit: limitCard3,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabelWithColorIndicator({
    required Color color,
    required String title,
    required int progress,
    required int limit,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Text(
                '$progress / $limit',
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StackedRingProgressBar extends CustomPainter {
  final int progressCard1;
  final int limitCard1;
  final int progressCard2;
  final int limitCard2;
  final int progressCard3;
  final int limitCard3;
  final Color ring1Color;
  final Color ring2Color;
  final Color ring3Color;
  final double shadeOpacity;

  StackedRingProgressBar({
    required this.progressCard1,
    required this.limitCard1,
    required this.progressCard2,
    required this.limitCard2,
    required this.progressCard3,
    required this.limitCard3,
    required this.ring1Color,
    required this.ring2Color,
    required this.ring3Color,
    required this.shadeOpacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    double outerRadius = min(size.width, size.height) / 2;
    double innerRadius = outerRadius - 25;
    double innerInnerRadius = innerRadius - 25;

    drawShadedArc(
      canvas,
      size,
      progressCard1,
      limitCard1,
      outerRadius,
      ring1Color,
      shadeOpacity,
    );

    drawShadedArc(
      canvas,
      size,
      progressCard2,
      limitCard2,
      innerRadius,
      ring2Color,
      shadeOpacity,
    );

    drawShadedArc(
      canvas,
      size,
      progressCard3,
      limitCard3,
      innerInnerRadius,
      ring3Color,
      shadeOpacity,
    );
  }

  void drawShadedArc(Canvas canvas, Size size, int progress, int limit,
      double radius, Color color, double opacity) {
    double angle = 2 * pi * (progress / limit);

    Paint darkShadePaint = Paint()
      ..color = color.withOpacity(opacity * 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: radius,
      ),
      pi / 2,
      angle,
      false,
      darkShadePaint,
    );

    Paint lightShadePaint = Paint()
      ..color = color.withOpacity(opacity * 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: radius,
      ),
      pi / 2 + angle,
      2 * pi - angle,
      false,
      lightShadePaint,
    );

    Paint progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: radius,
      ),
      pi / 2,
      angle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
