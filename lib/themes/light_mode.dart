import 'package:flutter/material.dart';

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    //settings
    secondaryContainer: Color(0xfff7f7f7), //setting first 4 widget color
    surfaceContainerHigh: Color(0xfff1fcff), // realse widget in setting
    surface: Color(0xff1e1e1e), // text color in setting
    //home
    primaryFixed: Color(0xffa1a1a1), //two text in the top of the screen 
    primaryContainer: Color.fromARGB(
      255,
      233,
      233, 
      233,
    ), //home 9 containers color
    primaryFixedDim: Color(
      0xFF7DA2B4,
    ), //  the top banner with the prayers --- the not current praye ricon and text
    onPrimary: Color(0xFF00BCD4), // the current prayer container color
    onPrimaryContainer: Color(0xffedfbff), // the top banner container color
    // prayer time
    tertiaryContainer: Color.fromRGBO(
      1,
      183,
      241,
      0.2,
    ), //its the next prayer the blue one 
    onTertiaryContainer: Color.fromARGB(   
      115,
      172,
      172,
      172,
    ), //its not the nextprayer the grey one

    //Calender
    surfaceContainerHighest: Color(
      0xffecfaff,
    ), //the disactive calnder CONTAINER that is the false not true (isSelected)
    surfaceContainerLow: Color(
      0xff77a9b9,
    ), ////the disactive calnder TEXR that is the false not true (isSelected)
  ),
  scaffoldBackgroundColor: Colors.white, //scaffold color top
  highlightColor: Color(0xfff6f6f6), //scaffold color bottom
  primaryColor: Color(0xff01B7F1), 
  primaryColorLight: Colors.white,
  primaryColorDark: Colors.black,
);
