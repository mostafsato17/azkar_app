import 'dart:async';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/HomePageController.dart';

class CountdownController extends GetxController {
  late Duration remaining = Duration.zero;
  Timer? timer;
  String formattedTime = '00:00:00';
  String salat = '';
  late HomepagecontrollerTemp controller;

  late DateTime now;
  late String timeNow;
  @override
  void onInit() {
    controller = Get.put(HomepagecontrollerTemp());
    super.onInit();
    now = DateTime.now();
    initalTime();
    startCountdownToNextPrayer();
  }

  void initalTime(/* current time  */) {
    int h = now.hour;
    int m = now.minute;

    if (h < 10 && m < 10) {
      // 9:9
      timeNow = '0${h.toString()}:0${now.minute.toString()}';
    } else if (h < 10 && m >= 10) {
      //10:10
      timeNow = '0${h.toString()}:${now.minute.toString()}';
    } else if (h >= 10 && m < 10) {
      //10:10
      timeNow = '${h.toString()}:0${now.minute.toString()}';
    } else {
      timeNow = '${h.toString()}:${now.minute.toString()}';
    }
    print('$timeNow ===============**************');
  }

  void startCountdownToNextPrayer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      now = DateTime.now();
      final hour = now.hour;
      salat = detectSalat(hour);

      int h = getHour(salat);
      int m = getMinute(salat);

      DateTime target = DateTime(now.year, now.month, now.day, h, m, 0);

      if (target.isBefore(now)) {
        target = target.add(Duration(days: 1));
      }

      remaining = target.difference(now);

      if (remaining.isNegative || remaining == Duration.zero) {
        remaining = Duration.zero;
      }

      formattedTime = formatDuration(remaining);
      update();
    });
  }

  String detectSalat(int hour) {
    if (controller.calendarresponseBody == null ||
        controller.calendarresponseBody!['data'] == null ||
        controller.calendarresponseBody!['data']['timings'] == null) {
      return 'الفجر';
    }

    final times = controller.calendarresponseBody!['data']['timings'];

    int getH(String key) {
      if (times[key] == null) return 0;
      return int.parse(times[key].substring(0, 2));
    }

    if (hour >= getH('Isha') || hour < getH('Fajr')) {
      // print('Next prayer: Fajr');
      return 'الفجر';
    }

    if (hour >= getH('Fajr') && hour < getH('Dhuhr')) {
      // print('Next prayer: Dhuhr');
      return 'الظهر';
    }

    if (hour >= getH('Dhuhr') && hour < getH('Asr')) {
      // print('Next prayer: Asr');
      return 'العصر';
    }
    if (hour >= getH('Asr') && hour < getH('Maghrib')) {
      // print('Next prayer: Maghrib');
      return 'المغرب';
    }

    if (hour >= getH('Maghrib') && hour < getH('Isha')) {
      // print('Next prayer: Isha');
      return 'العشاء';
    }

    // print('Default: Next prayer is Fajr');
    return 'الفجر';
  }

  int getHour(String salat) {
    if (controller.calendarresponseBody == null ||
        controller.calendarresponseBody!['data'] == null ||
        controller.calendarresponseBody!['data']['timings'] == null) {
      return 0;
    }

    final times = controller.calendarresponseBody!['data']['timings'];
    switch (salat) {
      case 'الفجر':
        return int.parse(times['Fajr'].substring(0, 2));
      case 'الظهر':
        return int.parse(times['Dhuhr'].substring(0, 2));
      case 'العصر':
        return int.parse(times['Asr'].substring(0, 2));
      case 'المغرب':
        return int.parse(times['Maghrib'].substring(0, 2));
      case 'العشاء':
        return int.parse(times['Isha'].substring(0, 2));
      default:
        return 0;
    }
  }

  int getMinute(String salat) {
    if (controller.calendarresponseBody == null ||
        controller.calendarresponseBody!['data'] == null ||
        controller.calendarresponseBody!['data']['timings'] == null) {
      return 0;
    }

    final times = controller.calendarresponseBody!['data']['timings'];
    switch (salat) {
      case 'الفجر':
        return int.parse(times['Fajr'].substring(3, 5));
      case 'الظهر':
        return int.parse(times['Dhuhr'].substring(3, 5));
      case 'العصر':
        return int.parse(times['Asr'].substring(3, 5));
      case 'المغرب':
        return int.parse(times['Maghrib'].substring(3, 5));
      case 'العشاء':
        return int.parse(times['Isha'].substring(3, 5));
      default:
        return 0;
    }
  }

  String nextPrayerTimeWidget(String salat) {
    if (controller.calendarresponseBody == null ||
        controller.calendarresponseBody!['data'] == null ||
        controller.calendarresponseBody!['data']['timings'] == null) {
      return '';
    }

    final times = controller.calendarresponseBody!['data']['timings'];
    String? timeString;

    switch (salat) {
      case 'الفجر':
        timeString = times['Fajr'];
        break;
      case 'الظهر':
        timeString = times['Dhuhr'];
        break;
      case 'العصر':
        timeString = times['Asr'];
        break;
      case 'المغرب':
        timeString = times['Maghrib'];
        break;
      case 'العشاء':
        timeString = times['Isha'];
        break;
      default:
        return '';
    }

    if (timeString == null) return '';

    // Parse the time string (assuming format "HH:MM")
    final timeParts = timeString.split(':');
    if (timeParts.length != 2) return '';

    final hour = int.tryParse(timeParts[0]) ?? 0;
    final minute = int.tryParse(timeParts[1]) ?? 0;

    // Format with leading zeros
    final formattedTime =
        "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";

    switch (salat) {
      case 'الفجر':
        return "$formattedTime صباحا";
      case 'الظهر':
        return "$formattedTime ظهرا";
      case 'العشاء':
      case 'المغرب':
      case 'العصر':
        return "$formattedTime مساءا";
      default:
        return '';
    }
  }
  // String nextPrayerTimeWidget(String salat) {
  //   final hour = getHour(salat);
  //   final minute = getMinute(salat);

  //   // Format hour and minute with leading zeros
  //   final formattedHour = hour.toString().padLeft(2, '0');
  //   final formattedMinute = minute.toString().padLeft(2, '0');

  //   switch (salat) {
  //     case 'الفجر':
  //       return "$formattedHour:$formattedMinute صباحا";
  //     case 'الظهر':
  //       return "$formattedHour:$formattedMinute ظهرا";
  //     case 'العشاء': 
  //     case 'المغرب':
  //     case 'العصر':
  //       return "$formattedHour:$formattedMinute مساءا";
  //     default:
  //       return '';
  //   }
  // }

  String nextPrayerNameWidget(String currentPrayerName) {
    switch (currentPrayerName) {
      case 'الفجر':
        return 'الظهر';
      case 'الظهر':
        return 'العصر';
      case 'العصر':
        return 'المغرب';
      case 'المغرب':
        return 'العشاء';
      default:
        return 'الفجر';
    }
  }

  String previousPrayerNameWidget(String currentPrayerName) {
    switch (currentPrayerName) {
      case 'الظهر':
        return 'الفجر';
      case 'العصر':
        return 'الظهر';
      case 'المغرب':
        return 'العصر';
      case 'العشاء':
        return 'المغرب';
      case 'الفجر':
        return 'العشاء';
      default:
        return 'الفجر';
    }
  }

  String formatDuration(Duration d) {
    final hours = d.inHours.toString().padLeft(2, '0');
    final minutes = (d.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return "$hours:$minutes:$seconds";
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
