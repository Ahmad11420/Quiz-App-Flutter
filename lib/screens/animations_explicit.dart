// import 'package:flutter/material.dart';

// // Explicit & Implicit

// // There are two types of Animations in flutter (1) Implicit (2) Explicit
// // In Implicit we only give starting and ending values and flutter recognize it automaically
// // Such as we only give the duration ,color etc but
// // IN EXPLICIT we make proper make proper conatiners and set their time and animate manually
// class Animations extends StatefulWidget {
//   const Animations({super.key});

//   @override
//   State<Animations> createState() => _AnimationsState();
// }

// class _AnimationsState extends State<Animations> {
//   bool isExpanded = false;
//   double _padding = 20.0;
//   final double _opacity = 0.5;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Center(
//             child: AnimatedContainer(
//               duration: Duration(seconds: 4),
//               curve: Curves.easeInOutCubicEmphasized,
//               height: isExpanded ? 200 : 100,
//               width: isExpanded ? 200 : 100,
//               decoration: BoxDecoration(
//                 color: isExpanded ? Colors.red : Colors.blue,
//                 borderRadius: BorderRadius.circular(100),
//               ),
//             ),
//           ),
//           Center(
//             child: AnimatedOpacity(
//               duration: Duration(seconds: 2),
//               opacity: _opacity,
//               child: Container(height: 100, width: 100, color: Colors.blue),
//             ),
//           ),
//           Container(
//             height: 20,
//             width: 20,
//             color: Colors.red,
//             child: Center(
//               child: Text(
//                 'Hello',
//                 style: TextStyle(color: Colors.white, fontSize: 24),
//               ),
//             ),
//           ),

//           Center(
//             child: AnimatedPadding(
//               duration: Duration(seconds: 1),
//               padding: EdgeInsets.all(_padding),
//               curve: Curves.easeInOut,
//               child: Container(color: Colors.blue, width: 100, height: 100),
//             ),
//           ),
//           FilledButton(
//             onPressed: () {
//               setState(() {
//                 _padding = _padding == 20.0 ? 50.0 : 20.0;
//               });
//             },
//             child: Text('Press IT'),
//           ),
//         ],
//       ),
//     );
//   }
// }
