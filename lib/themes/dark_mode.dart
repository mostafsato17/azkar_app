import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    //settings
    secondaryContainer: Color(
      0xff2a2a2a,
    ), //setting first 4 widget color - dark grey background
    surfaceContainerHigh: Color(
      0xff1a3540,
    ), // release widget in setting - dark teal
    surface: Color(0xffe0e0e0), // text color in setting - light grey text
    //home
    primaryFixed: Color(
      0xff888888,
    ), //two text in the top of the screen - muted grey
    primaryContainer: Color(
      0xff3a3a3a,
    ), //home 9 containers color - dark grey containers
    primaryFixedDim: Color( 
      0xff5a7a8a,
    ), // the top banner with the prayers --- the not current prayer icon and text - muted blue-grey
    onPrimary: Color(
      0xff0099b3,
    ), // the current prayer container color - darker cyan
    onPrimaryContainer: Color(
      0xff1a2a30,
    ), // the top banner container color - very dark blue-grey
    // prayer time
    tertiaryContainer: Color.fromRGBO(
      1,
      183,
      241,
      0.3,
    ), //its the next prayer the blue one - slightly more opaque for dark mode
    onTertiaryContainer: Color.fromARGB( 
      180,
      100,
      100,
      100,
    ), //its not the next prayer the grey one - darker grey with more opacity
    //Calendar
    surfaceContainerHighest: Color(
      0xff2a3a40,
    ), //the disactive calendar CONTAINER that is the false not true (isSelected) - dark blue-grey
    surfaceContainerLow: Color(
      0xff4a6a7a,
    ), //the disactive calendar TEXT that is the false not true (isSelected) - lighter blue-grey
  ),
  scaffoldBackgroundColor: Color(
    0xff121212,
  ), //scaffold color top - material dark background
  highlightColor: Color(
    0xff1e1e1e,
  ), //scaffold color bottom - slightly lighter dark
  primaryColor: Color(
    0xff01B7F1,
  ), // keeping the same blue accent for consistency
  primaryColorLight: Color(0xff2a2a2a), // dark grey instead of white
  primaryColorDark: Color(0xffe0e0e0), // light grey instead of black
);
