// import 'package:flutter/material.dart';

// class TextFiled_edit extends StatelessWidget {
//   final TextEditingController controller;
//   final String name;
//   final IconData? icon;
//   final bool isPassword;
//   final Function(String)? onChanged;
//   final Widget? suffixIcon;

//   const TextFiled_edit({
//     super.key,
//     required this.controller,
//     required this.name,
//     required this.icon,
//     required this.isPassword,
//     required this.suffixIcon,
//     this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 30),
//       child: TextField(
//         obscureText: isPassword,
//         controller: controller,
//         onChanged: onChanged,
//         decoration: InputDecoration(
//           hintText: name,
//           hintStyle: TextStyle(
//             color: Colors.grey,
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),

//           prefixIcon:
//               (icon != null)
//                   ? Padding(
//                     padding: EdgeInsets.only(left: 20, right: 10),
//                     child: Icon(icon, color: Colors.blueGrey),
//                   )
//                   : null,
//           filled: true,
//           fillColor: Theme.of(context).primaryColorLight,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide(color: Colors.blueGrey.shade100),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide(color: Colors.blueGrey.shade100),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(30),
//             borderSide: BorderSide(color: Colors.blueGrey, width: 1.5),
//           ),
//           suffixIcon: suffixIcon,
//         ),
//       ),
//     );
//   }
// }
