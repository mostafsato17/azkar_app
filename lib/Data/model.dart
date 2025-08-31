import 'package:flutter/material.dart';

class PrayerTime {
  final String name;
  final String time; 
  final IconData iconAvtive;
  final IconData iconDisAvtive;
  final bool isActive;

  PrayerTime(
    this.name,
    this.time,
    this.iconAvtive,
    this.iconDisAvtive,
    this.isActive,
  );
}
