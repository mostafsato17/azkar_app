import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/HomePageController.dart';
import 'package:islamic_project/Data/model.dart';

DateTime now = DateTime.now();
int hour = now.hour;
int minute = now.minute;
final HomepagecontrollerTemp controller = Get.put(HomepagecontrollerTemp());
int timeToMinutes(String timeString) {
  final parts = timeString.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}

bool isTimeBetween(String startTime, String endTime) {
  final currentMinutes = hour * 60 + minute;
  final startMinutes = timeToMinutes(startTime);
  final endMinutes = timeToMinutes(endTime);

  if (endMinutes < startMinutes) {
    return currentMinutes >= startMinutes || currentMinutes < endMinutes;
  } else {
    return currentMinutes >= startMinutes && currentMinutes < endMinutes;
  }
}

final List<PrayerTime> prayerTimes = [
  PrayerTime(
    "الفجر",
    controller.calendarresponseBody!['data']['timings']['Fajr'],
    Icons.nightlight_outlined,
    Icons.nightlight_round,
    _isFajrTime(),
  ),
  PrayerTime(
    "الشروق",
    controller.calendarresponseBody!['data']['timings']['Sunrise'],
    CupertinoIcons.sunrise,
    CupertinoIcons.sunrise_fill,
    _isSunriseTime(),
  ),
  PrayerTime(
    "الظهر",
    controller.calendarresponseBody!['data']['timings']['Dhuhr'],
    Icons.wb_sunny_outlined,
    Icons.wb_sunny,
    _isDhuhrTime(),
  ),
  PrayerTime(
    "العصر",
    controller.calendarresponseBody!['data']['timings']['Asr'],
    Icons.cloud_outlined,
    Icons.cloud,
    _isAsrTime(),
  ),
  PrayerTime(
    "المغرب",
    controller.calendarresponseBody!['data']['timings']['Maghrib'],
    Icons.wb_twilight_outlined,
    Icons.wb_twilight,
    _isMaghribTime(),
  ),
  PrayerTime(
    "العشاء",
    controller.calendarresponseBody!['data']['timings']['Isha'],
    Icons.nightlight_outlined,
    Icons.nightlight_round,
    _isIshaTime(),
  ),
];

bool _isFajrTime() {
  final currentMinutes = hour * 60 + minute;
  final ishaMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Isha'],
  );
  final fajrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Fajr'],
  );

  return currentMinutes >= ishaMinutes || currentMinutes < fajrMinutes;
}

bool _isSunriseTime() {
  final currentMinutes = hour * 60 + minute;
  final fajrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Fajr'],
  );
  final sunriseMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Sunrise'],
  );

  return currentMinutes >= fajrMinutes && currentMinutes < sunriseMinutes;
}

bool _isDhuhrTime() {
  final currentMinutes = hour * 60 + minute;
  final sunriseMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Sunrise'],
  );
  final dhuhrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Dhuhr'],
  );

  return currentMinutes >= sunriseMinutes && currentMinutes < dhuhrMinutes;
}

bool _isAsrTime() {
  final currentMinutes = hour * 60 + minute;
  final dhuhrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Dhuhr'],
  );
  final asrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Asr'],
  );

  return currentMinutes >= dhuhrMinutes && currentMinutes < asrMinutes;
}

bool _isMaghribTime() {
  final currentMinutes = hour * 60 + minute;
  final asrMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Asr'],
  );
  final maghribMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Maghrib'],
  );

  return currentMinutes >= asrMinutes && currentMinutes < maghribMinutes;
}

bool _isIshaTime() {
  final currentMinutes = hour * 60 + minute;
  final maghribMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Maghrib'],
  );
  final ishaMinutes = timeToMinutes(
    controller.calendarresponseBody!['data']['timings']['Isha'],
  );

  return currentMinutes >= maghribMinutes && currentMinutes < ishaMinutes;
}
