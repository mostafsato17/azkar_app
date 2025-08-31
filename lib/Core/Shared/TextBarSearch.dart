// import 'package:islamic_project/Core/Constant/appcolor.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';

// class Textbar extends StatelessWidget {
//   final String name;

//   final String? Function(String?)? valid; 
//   final TextEditingController controller;
//   final bool? isshow;
//   final void Function()? onTapicon;
//   Textbar({
//     super.key,
//     required this.name,
//     required this.controller,

//     required this.valid,
//     this.isshow,
//     this.onTapicon,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(top: 20,right: 20,left: 20),
//       child: TextFormField(
//         obscureText: isshow == null || isshow == false ? false : true,
//         validator: valid,
//         controller: controller,
//         decoration: InputDecoration(
//           prefixIcon: Padding(
//             padding: EdgeInsets.only(left: 25),
            
//             child: SvgPicture.asset("assets/images/Search.svg")
//             // Icon(Icons.search, color: Color(0xff3E5481), size: 30),
//           ),
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           contentPadding: const EdgeInsets.symmetric(
//             vertical: 17.5,
//             horizontal: 20,
//           ),
//           filled: true,
//           fillColor: Appcolor.formColor(context),
//           hintText: name,
//           hintStyle: TextStyle(color: Color(0xff9FA5C0)),
//           enabledBorder: OutlineInputBorder(
//             // borderSide: BorderSide(color: Color(0xff9FA5C0)),
//             borderSide: BorderSide(color: Appcolor.backgroundColors(context)),

//             borderRadius: BorderRadius.circular(50),
//           ),
//           focusedBorder: OutlineInputBorder(
//             // borderSide: BorderSide(color: Color(0xff9FA5C0)),
//             borderSide: BorderSide(color: Appcolor.backgroundColors(context)),

//             borderRadius: BorderRadius.circular(50),
//           ),
//         ),
//       ),
//     );
//   }
// }
