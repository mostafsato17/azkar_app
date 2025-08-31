
// class Homepage extends StatelessWidget {
//   const Homepage({super.key});
 
//   @override
//   Widget build(BuildContext context) {
//     Get.put(HomepagecontrollerTemp());
//     Get.put(CountdownController());

//     return ScaffoldUpgrade( 
//       body: GetBuilder<HomepagecontrollerTemp>(
//         builder: (controller) {
//           if (!controller.hasTimedOut) {
//             return buildLoadingWidget(name: 'جاري تحميل الواجهة'); 
//           } else if (!controller.isDataLoaded) {
//             return buildErrorWidget();
//           } else {
//             return SingleChildScrollView(
//               child: Column( 
//                 children: [
//                   const SizedBox(height: 30),
//                   const PrayerTimeCurrentPlace(),
//                   const SizedBox(height: 8),

//                   PrayerTimesWidget(),

//                   HomeMiddleBannerWidget(),

//                   const HomeAllPrayerBannerWidget(),
//                 ],
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:get/get_utils/src/extensions/internacionalization.dart';
// import 'package:get/state_manager.dart';
// import 'package:islamic_project/Controller/HomeControllers/countDownController.dart';
 
// class HomeMiddleBannerWidget extends GetView<CountdownController> {
//   // final String currentPrayerName;
//   // final String currentTime;
//   // final String nextPrayerName; 
//   // final String nextPrayerTime; 
//   const HomeMiddleBannerWidget({  
//     super.key,
//     // required this.currentPrayerName,
//     // required this.currentTime, 
//     // required this.nextPrayerName,
//     // required this.nextPrayerTime,
//   });

//   @override
//   Widget build(BuildContext context) {  
//     return GetBuilder<CountdownController>( 
//       // init: CountdownController(),
//       builder: (controller) {
//         return Container(
//           margin: EdgeInsets.only(top: 14, bottom: 9),
//           height: 170, //165,
//           width: 360, //339,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Color(0xff7fe8ff), Color(0xffe4faff)],
//             ),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Row(
//             children: [
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   SizedBox(height: 10),
//                   Text(
//                         controller.previousPrayerNameWidget(controller.salat),
//                     style: TextStyle(fontSize: 14, color: Color(0xff1B6180)),
//                   ),
//                   Text(
//                     controller.timeNow,
//                     style: TextStyle(
//                       fontSize: 36,
//                       color: Color(0xff1B6180),
//                       fontWeight: FontWeight.w900,
//                     ),
//                   ),
//                   Text(
//                     "${"5".tr}: ${controller.salat}",
//                     style: TextStyle(fontSize: 14, color: Color(0xff1B6180)),
//                   ),
//                   SizedBox(height: 15),
//                   Row(
//                     children: [
//                       Text(
//                         controller.nextPrayerTimeWidget(controller.salat),
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Color(0xff1B6180),
//                           fontWeight: FontWeight.w900,
//                         ),
//                       ),
//                       SizedBox(width: 40), 
//                     ],
//                   ),
//                 ],
//               ),
//               Spacer(),
//               Column(
//                 children: [
//                   Spacer(),
//                   SizedBox(height: 140, child: Image.asset("assets/xxx.png")),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }



// class PrayerTimesWidget extends StatelessWidget {
//   PrayerTimesWidget({Key? key}) : super(key: key);
 
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 90,
//       width: double.infinity,
//       color: Theme.of(context).colorScheme.onPrimaryContainer,

//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: prayerTimes.map((time) => PrayerTimeItem(time)).toList(),
//         // children:
//             // prayerTimesAlternative.map((time) => PrayerTimeItem(time)).toList(),
//       ),
//     );
//   }
// }

// class PrayerTimeItem extends StatelessWidget {
//   final PrayerTime prayerTime;

//   const PrayerTimeItem(this.prayerTime, {Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 55,
//       padding: const EdgeInsets.symmetric(vertical: 10.0),
//       decoration: BoxDecoration(
//         color:
//             prayerTime.isActive
//                 ? Theme.of(context).colorScheme.onPrimary
//                 : null,
//         borderRadius: BorderRadius.circular(8.0),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             prayerTime.isActive
//                 ? prayerTime.iconAvtive
//                 : prayerTime.iconDisAvtive,
//             color:
//                 prayerTime.isActive
//                     ? Theme.of(context).primaryColorLight
//                     : Theme.of(context).colorScheme.primaryFixedDim,
//             size: 24.0,
//           ),

//           Text(
//             prayerTime.name,
//             style: TextStyle(
//               color:
//                   prayerTime.isActive
//                       ? Theme.of(context).primaryColorLight
//                       : Theme.of(context).colorScheme.primaryFixedDim,
//               fontSize: 18.0,
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),

//           Text(
//             prayerTime.time.substring(0, 5),
//             style: TextStyle(
//               color:
//                   prayerTime.isActive
//                       ? Theme.of(context).primaryColorLight
//                       : Theme.of(context).colorScheme.primaryFixedDim,
//               fontSize: 14.0,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }



// int hour = now.hour;
// int minute = now.minute;
// final HomepagecontrollerTemp controller = Get.put(HomepagecontrollerTemp());
// int timeToMinutes(String timeString) {
//   final parts = timeString.split(':');
//   return int.parse(parts[0]) * 60 + int.parse(parts[1]);
// }

// bool isTimeBetween(String startTime, String endTime) {
//   final currentMinutes = hour * 60 + minute;
//   final startMinutes = timeToMinutes(startTime);
//   final endMinutes = timeToMinutes(endTime);

//   if (endMinutes < startMinutes) {
//     return currentMinutes >= startMinutes || currentMinutes < endMinutes;
//   } else {
//     return currentMinutes >= startMinutes && currentMinutes < endMinutes;
//   }
// }

// final List<PrayerTime> prayerTimes = [
//   PrayerTime(
//     "الفجر",
//     controller.calendarresponseBody!['data']['timings']['Fajr'],
//     Icons.nightlight_outlined,
//     Icons.nightlight_round,
//     _isFajrTime(),
//   ),
//   PrayerTime(
//     "الشروق",
//     controller.calendarresponseBody!['data']['timings']['Sunrise'],
//     CupertinoIcons.sunrise,
//     CupertinoIcons.sunrise_fill,
//     _isSunriseTime(),
//   ),
//   PrayerTime(
//     "الظهر",
//     controller.calendarresponseBody!['data']['timings']['Dhuhr'],
//     Icons.wb_sunny_outlined,
//     Icons.wb_sunny,
//     _isDhuhrTime(),
//   ),
//   PrayerTime(
//     "العصر",
//     controller.calendarresponseBody!['data']['timings']['Asr'],
//     Icons.cloud_outlined,
//     Icons.cloud,
//     _isAsrTime(),
//   ),
//   PrayerTime(
//     "المغرب",
//     controller.calendarresponseBody!['data']['timings']['Maghrib'],
//     Icons.wb_twilight_outlined,
//     Icons.wb_twilight,
//     _isMaghribTime(),
//   ),
//   PrayerTime(
//     "العشاء",
//     controller.calendarresponseBody!['data']['timings']['Isha'],
//     Icons.nightlight_outlined,
//     Icons.nightlight_round,
//     _isIshaTime(),
//   ),
// ];

// bool _isFajrTime() {
//   final currentMinutes = hour * 60 + minute;
//   final ishaMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Isha'],
//   );
//   final fajrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Fajr'],
//   );

//   return currentMinutes >= ishaMinutes || currentMinutes < fajrMinutes;
// }

// bool _isSunriseTime() {
//   final currentMinutes = hour * 60 + minute;
//   final fajrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Fajr'],
//   );
//   final sunriseMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Sunrise'],
//   );

//   return currentMinutes >= fajrMinutes && currentMinutes < sunriseMinutes;
// }

// bool _isDhuhrTime() {
//   final currentMinutes = hour * 60 + minute;
//   final sunriseMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Sunrise'],
//   );
//   final dhuhrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Dhuhr'],
//   );

//   return currentMinutes >= sunriseMinutes && currentMinutes < dhuhrMinutes;
// }

// bool _isAsrTime() {
//   final currentMinutes = hour * 60 + minute;
//   final dhuhrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Dhuhr'],
//   );
//   final asrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Asr'],
//   );

//   return currentMinutes >= dhuhrMinutes && currentMinutes < asrMinutes;
// }

// bool _isMaghribTime() {
//   final currentMinutes = hour * 60 + minute;
//   final asrMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Asr'],
//   );
//   final maghribMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Maghrib'],
//   );

//   return currentMinutes >= asrMinutes && currentMinutes < maghribMinutes;
// }

// bool _isIshaTime() {
//   final currentMinutes = hour * 60 + minute;
//   final maghribMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Maghrib'],
//   );
//   final ishaMinutes = timeToMinutes(
//     controller.calendarresponseBody!['data']['timings']['Isha'],
//   );

//   return currentMinutes >= maghribMinutes && currentMinutes < ishaMinutes;
// }





// class PrayerTimePage extends StatelessWidget {
//   const PrayerTimePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Get.put(SettingscontrollerTemp());
//     Get.put(HomepagecontrollerTemp());

//     return GetBuilder<HomepagecontrollerTemp>(
//       builder: (controller) {
//         return ScaffoldUpgrade(
//           body: Stack(
//             children: [
//               const PrayertimeBackgroundWidget(),
//               SafeArea(
//                 child: !controller.hasTimedOut
//                     ? const Center(
//                         child: CircularProgressIndicator(),
//                       )
//                     : !controller.isDataLoaded
//                         ? Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center, 
//                               children: [
//                                 Text(
//                                   'Failed to load prayer times',
//                                   style: TextStyle(
//                                     color: Theme.of(context).colorScheme.error,
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 SizedBox(height: 16),
//                                 ElevatedButton(
//                                   onPressed: () => controller.retryFetchingData(),
//                                   child: Text('Retry'),
//                                 ),
//                               ],
//                             ),
//                           ) 
//                         : ListView(
//                           children: [
//                             TitleWidget(
//                               isTitle: true, 
//                               name: '48'.tr,
//                               icon: Icons.punch_clock_outlined,
//                             ),
//                             const PrayerTimeCurrentPlace(),
//                             const SizedBox(height: 20),
//                             const MiniClockWidget(),
//                             const SizedBox(height: 20),
//                             const PrayerTimerWidget(),
//                             const SizedBox(height: 6),
//                             Column(
//                               children:
//                                   prayerTimes
//                                       .where(
//                                         (prayer) => prayer.name != "الشروق",
//                                       )
//                                       .map(
//                                         (prayer) => PrayerTimeWidget(
//                                           isPrayerNext: prayer.isActive,
//                                           prayerTime: prayer.time,
//                                           prayerName: prayer.name,
//                                           prayerIcon:
//                                               prayer.isActive
//                                                   ? prayer.iconAvtive
//                                                   : prayer.iconDisAvtive,
//                                         ),
//                                       )
//                                       .toList(),
//                             ),
//                           ],
//                         ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }


//   Widget build(BuildContext context) {
//     Get.put(CountdownController()); 
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center, 
//       children: [
//         GetBuilder<CountdownController>(
//           init: CountdownController(),
//           builder: (controller) {
//             return Text(
//               "-${controller.formattedTime}",
//               style: TextStyle(
//                 color: Theme.of(context).colorScheme.primaryFixed,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             );
//           },
//         ),
//         SizedBox(width: 19),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Text(
//               '3'.tr,
//               style: TextStyle(
//                 color: Theme.of(context).colorScheme.primaryFixed,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             GetBuilder<CountdownController>(
//               init: CountdownController(),
//               builder: (controller) {
//                 return Text(
//                   " ${'4'.tr} ${controller.salat}",
//                   style: TextStyle(
//                     color: Theme.of(context).primaryColor,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w900,
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }




// abstract class Homepagecontroller extends GetxController {}  

// class HomepagecontrollerTemp extends Homepagecontroller {
//   String? link;
//   String? calendarlink;
//   String? time;
//   DateTime? today;
//   PrayrstimecontrollerTemp? prayerController;

//   Map<String, dynamic>? responseBody;
//   Map<String, dynamic>? calendarresponseBody;

//   bool isLoading = false;
//   bool isLoadingCalendar = false;
//   bool hasTimedOut = false;

//   bool get isDataLoaded =>
//       !isLoading &&
//       !isLoadingCalendar &&
//       responseBody != null &&
//       calendarresponseBody != null &&
//       calendarresponseBody!["data"] != null;

//   bool get isAnyLoading => isLoading || isLoadingCalendar;

//   @override
//   void onInit() async {
//     super.onInit();
//     prayerController = Get.put(PrayrstimecontrollerTemp());
//     Future.delayed(Duration(seconds: 15), () {
//       hasTimedOut = true;
//       update();
//     });
//     try {
//       await getUserLocation();
//       await waitingForTheData();
//       await Future.wait([fetchPrayerTimes(), fetchCalenderTimes()]);
//     } catch (e) {
//     } finally {
//       update();
//     }
//   }

//   Future<void> fetchPrayerTimes() async {
//     isLoading = true;
//     update();

//     try {
//       if (link == null) {
//         throw Exception('Prayer times link is not initialized');
//       }

//       final response = await http
//           .get(Uri.parse(link!))
//           .timeout(
//             Duration(seconds: 15),
//             onTimeout: () {
//               throw TimeoutException('The request timed out');
//             },
//           );

//       if (response.statusCode == 200) {
//         responseBody = json.decode(response.body);
//         print("Prayer times loaded successfully");
//       } else {
//         print("Failed to load prayer times: ${response.statusCode}");
//         responseBody = null;
//         throw Exception('Failed to load prayer times: ${response.statusCode}');
//       }
//     } catch (e) {
//       print("Error fetching prayer times: $e");
//       responseBody = null;
//       throw e;
//     } finally {
//       isLoading = false;
//       update();
//     }
//   }

//   Future<void> fetchCalenderTimes() async {
//     isLoadingCalendar = true;
//     update();
//     try {
//       if (calendarlink == null) {
//         throw Exception('Calendar link is not initialized');
//       }

//       final response = await http
//           .get(Uri.parse(calendarlink!))
//           .timeout(
//             Duration(seconds: 15),
//             onTimeout: () {
//               throw TimeoutException('The request timed out');
//             },
//           );

//       if (response.statusCode == 200) {
//         calendarresponseBody = json.decode(response.body);
//         print("Calendar times loaded successfully");
//       } else {
//         print("Failed to load calendar times: ${response.statusCode}");
//         calendarresponseBody = null;
//         throw Exception(
//           'Failed to load calendar times: ${response.statusCode}',
//         );
//       }
//     } catch (e) {
//       print("Error fetching calendar times: $e");
//       calendarresponseBody = null;
//       throw e;
//     } finally {
//       isLoadingCalendar = false;
//       update();
//     }
//   }

//   Future<void> debugNetworkAndLocation() async {
//     print("=== DEBUG INFO ===");

//       final response = await http
//           .get(Uri.parse('https://www.google.com'))
//           .timeout(Duration(seconds: 5));
//       print(
//         "Internet connectivity: ${response.statusCode == 200 ? 'OK' : 'FAILED'}",
//       );
//     } catch (e) {
//       print("Internet connectivity: FAILED - $e");
//     }

//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       print("Location services enabled: $serviceEnabled");

//       LocationPermission permission = await Geolocator.checkPermission();
//       print("Location permission: $permission");

//       if (serviceEnabled && permission == LocationPermission.whileInUse ||
//           permission == LocationPermission.always) {
//         Position position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.low,
//         ).timeout(Duration(seconds: 5));
//         print("Current position: ${position.latitude}, ${position.longitude}");
//       }
//     } catch (e) {
//       print("Location check failed: $e");
//     }

//     print(
//       "City: ${prayerController?.city}, Country: ${prayerController?.country}",
//     );
//     print("Prayer API URL: $link");
//     print("Calendar API URL: $calendarlink");
//     print("==================");
//   }

//   Future<void> getUserLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;

//     try {
//       serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         print('Location services are disabled on the device');
//         await Geolocator.openLocationSettings();
//         throw Exception(
//           'Location services are disabled. Please enable them and try again.',
//         );
//       }

//       Position? position;
//       try {
//         position = await Geolocator.getCurrentPosition(
//           desiredAccuracy: LocationAccuracy.high,
//         ).timeout(Duration(seconds: 10));
//       } catch (e) {
//         print("High accuracy failed, trying medium: $e");
//         try {
//           position = await Geolocator.getCurrentPosition(
//             desiredAccuracy: LocationAccuracy.medium,
//           ).timeout(Duration(seconds: 10));
//         } catch (e) {
//           print("Medium accuracy failed, trying low: $e");
//           position = await Geolocator.getCurrentPosition(
//             desiredAccuracy: LocationAccuracy.low,
//           ).timeout(Duration(seconds: 10));
//         }
//       }

//       print('Position obtained: ${position.latitude}, ${position.longitude}');

//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       ).timeout(Duration(seconds: 15));

//       if (placemarks.isEmpty) {
//         throw Exception('Could not determine location details');
//       }

//       Placemark place = placemarks[0];

//       // Try multiple fields for city
//       prayerController!.city =
//           place.locality ??
//           place.subAdministrativeArea ??
//           place.administrativeArea ??
//           place.subLocality ??
//           '';

//       prayerController!.country = place.country ?? '';

//       print(
//         'Location details - City: ${prayerController!.city}, Country: ${prayerController!.country}',
//       );

//       if (prayerController!.city.isEmpty || prayerController!.country.isEmpty) {
//       }
//     ${prayerController!.country}',
//    ${prayerController!.country}',
//       //   );
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<void> waitingForTheData() async {
//     try {
//       int attempts = 0;
//       while ((prayerController!.city.isEmpty ||
//               prayerController!.country.isEmpty) &&
//           attempts < 10) {
//         await Future.delayed(Duration(milliseconds: 500));
//         attempts++;
//       }

//       if (prayerController!.city.isEmpty || prayerController!.country.isEmpty) {
//       }

//       today = DateTime.now();
//       time = "${today!.hour}:${today!.minute.toString().padLeft(2, '0')}";

//       link =
//           'https://api.aladhan.com/v1/timingsByCity/${today!.day.toString().padLeft(2, '0')}-${today!.month.toString().padLeft(2, '0')}-${today!.year}?city=${prayerController!.city}&country=${prayerController!.country}&method=1';
//       calendarlink =
//           'https://api.aladhan.com/v1/timingsByAddress/${today!.day.toString().padLeft(2, '0')}-${today!.month.toString().padLeft(2, '0')}-${today!.year}?address=${prayerController!.city},${prayerController!.country}';

//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<void> retryFetchingData() async {
//     isLoading = true;
//     isLoadingCalendar = true;
//     hasTimedOut = false;
//     update();
//     await debugNetworkAndLocation();

//     try {
//       await getUserLocation();
//       await waitingForTheData();

//       await Future.wait([fetchPrayerTimes(), fetchCalenderTimes()]).timeout(
//         Duration(seconds: 15),
//         onTimeout: () {
//           throw TimeoutException('Data fetching timed out');
//         },
//       );
//     } catch (e) {
//       print("Retry failed: $e");
//     } finally {
//       hasTimedOut = true;
//       update();
//     }
//   }
// }





// class CountdownController extends GetxController {
//   late Duration remaining = Duration.zero;
//   Timer? timer;
//   String formattedTime = '00:00:00';
//   String salat = '';
//   late HomepagecontrollerTemp controller;

//   late DateTime now;
//   late String timeNow;
//   @override
//   void onInit() {
//     controller = Get.put(HomepagecontrollerTemp());
//     super.onInit();
//     now = DateTime.now();
//     initalTime();
//     startCountdownToNextPrayer();
//   }

//   void initalTime(/* current time  */) {
//     int h = now.hour;
//     int m = now.minute;

//     if (h < 10 && m < 10) {
//       // 9:9
//       timeNow = '0${h.toString()}:0${now.minute.toString()}';
//     } else if (h < 10 && m >= 10) {
//       //10:10
//       timeNow = '0${h.toString()}:${now.minute.toString()}';
//     } else if (h >= 10 && m < 10) {
//       //10:10
//       timeNow = '${h.toString()}:0${now.minute.toString()}';
//     } else {
//       timeNow = '${h.toString()}:${now.minute.toString()}';
//     }
//     print('$timeNow ===============**************');
//   }

//   void startCountdownToNextPrayer() {
//     timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       now = DateTime.now();
//       final hour = now.hour;
//       salat = detectSalat(hour);

//       int h = getHour(salat);
//       int m = getMinute(salat);

//       DateTime target = DateTime(now.year, now.month, now.day, h, m, 0);

//       if (target.isBefore(now)) {
//         target = target.add(Duration(days: 1));
//       }

//       remaining = target.difference(now);

//       if (remaining.isNegative || remaining == Duration.zero) {
//         remaining = Duration.zero;
//       }

//       formattedTime = formatDuration(remaining);
//       update();
//     });
//   }

//   String detectSalat(int hour) {
//     if (controller.calendarresponseBody == null ||
//         controller.calendarresponseBody!['data'] == null ||
//         controller.calendarresponseBody!['data']['timings'] == null) {
//       return 'الفجر';
//     }

//     final times = controller.calendarresponseBody!['data']['timings'];

//     int getH(String key) {
//       if (times[key] == null) return 0;
//       return int.parse(times[key].substring(0, 2));
//     }

//     if (hour >= getH('Isha') || hour < getH('Fajr')) {
//       // print('Next prayer: Fajr');
//       return 'الفجر';
//     }

//     if (hour >= getH('Fajr') && hour < getH('Dhuhr')) {
//       // print('Next prayer: Dhuhr');
//       return 'الظهر';
//     }

//     if (hour >= getH('Dhuhr') && hour < getH('Asr')) {
//       // print('Next prayer: Asr');
//       return 'العصر';
//     }
//     if (hour >= getH('Asr') && hour < getH('Maghrib')) {
//       // print('Next prayer: Maghrib');
//       return 'المغرب';
//     }

//     if (hour >= getH('Maghrib') && hour < getH('Isha')) {

//       return 'العشاء';
//     }


//     return 'الفجر';
//   }

//   int getHour(String salat) {
//     if (controller.calendarresponseBody == null ||
//         controller.calendarresponseBody!['data'] == null ||
//         controller.calendarresponseBody!['data']['timings'] == null) {
//       return 0;
//     }

//     final times = controller.calendarresponseBody!['data']['timings'];
//     switch (salat) {
//       case 'الفجر':
//         return int.parse(times['Fajr'].substring(0, 2));
//       case 'الظهر':
//         return int.parse(times['Dhuhr'].substring(0, 2));
//       case 'العصر':
//         return int.parse(times['Asr'].substring(0, 2));
//       case 'المغرب':
//         return int.parse(times['Maghrib'].substring(0, 2));
//       case 'العشاء':
//         return int.parse(times['Isha'].substring(0, 2));
//       default:
//         return 0;
//     }
//   }

//   int getMinute(String salat) {
//     if (controller.calendarresponseBody == null ||
//         controller.calendarresponseBody!['data'] == null ||
//         controller.calendarresponseBody!['data']['timings'] == null) {
//       return 0;
//     }

//     final times = controller.calendarresponseBody!['data']['timings'];
//     switch (salat) {
//       case 'الفجر':
//         return int.parse(times['Fajr'].substring(3, 5));
//       case 'الظهر':
//         return int.parse(times['Dhuhr'].substring(3, 5));
//       case 'العصر':
//         return int.parse(times['Asr'].substring(3, 5));
//       case 'المغرب':
//         return int.parse(times['Maghrib'].substring(3, 5));
//       case 'العشاء':
//         return int.parse(times['Isha'].substring(3, 5));
//       default:
//         return 0;
//     }
//   }

//   String nextPrayerTimeWidget(String salat) {
//     if (controller.calendarresponseBody == null ||
//         controller.calendarresponseBody!['data'] == null ||
//         controller.calendarresponseBody!['data']['timings'] == null) {
//       return '';
//     }

//     final times = controller.calendarresponseBody!['data']['timings'];
//     String? timeString;

//     switch (salat) {
//       case 'الفجر':
//         timeString = times['Fajr'];
//         break;
//       case 'الظهر':
//         timeString = times['Dhuhr'];
//         break;
//       case 'العصر':
//         timeString = times['Asr'];
//         break;
//       case 'المغرب':
//         timeString = times['Maghrib'];
//         break;
//       case 'العشاء':
//         timeString = times['Isha'];
//         break;
//       default:
//         return '';
//     }

//     if (timeString == null) return '';

//     final timeParts = timeString.split(':');
//     if (timeParts.length != 2) return '';

//     final hour = int.tryParse(timeParts[0]) ?? 0;
//     final minute = int.tryParse(timeParts[1]) ?? 0;

//     final formattedTime =
//         "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";

//     switch (salat) {
//       case 'الفجر':
//         return "$formattedTime صباحا";
//       case 'الظهر':
//         return "$formattedTime ظهرا";
//       case 'العشاء':
//       case 'المغرب':
//       case 'العصر':
//         return "$formattedTime مساءا";
//       default:
//         return '';
//     }
//   }


//   String nextPrayerNameWidget(String currentPrayerName) {
//     switch (currentPrayerName) {
//       case 'الفجر':
//         return 'الظهر';
//       case 'الظهر':
//         return 'العصر';
//       case 'العصر':
//         return 'المغرب';
//       case 'المغرب':
//         return 'العشاء';
//       default:
//         return 'الفجر';
//     }
//   }

//   String previousPrayerNameWidget(String currentPrayerName) {
//     switch (currentPrayerName) {
//       case 'الظهر':
//         return 'الفجر';
//       case 'العصر':
//         return 'الظهر';
//       case 'المغرب':
//         return 'العصر';
//       case 'العشاء':
//         return 'المغرب';
//       case 'الفجر':
//         return 'العشاء';
//       default:
//         return 'الفجر';
//     }
//   }

//   String formatDuration(Duration d) {
//     final hours = d.inHours.toString().padLeft(2, '0');
//     final minutes = (d.inMinutes % 60).toString().padLeft(2, '0');
//     final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
//     return "$hours:$minutes:$seconds";
//   }

//   @override
//   void onClose() {
//     timer?.cancel();
//     super.onClose();
//   }
// }


// look i have a bet problems and i want you to scan this files and determen if it issue or not

// 1- in homepage the widget PrayerTimesWidget i put it to tell me what the next prayer is , is it works like that or works other way ?

// 2-in homepage the widget HomeMiddleBannerWidget:
// controller.previousPrayerNameWidget(controller.salat), : the current prayer name
// controller.timeNow, : the current time
// "${"5".tr}: ${controller.salat}", : the next prayer name
// controller.nextPrayerTimeWidget(controller.salat), : the next prayer time

// are they works how i discrube or not ?

// 3- in prayertimepage the widget PrayerTimerWidget   the controller.formattedTime : how much time remine for the next prayer is it works like that 


// 4- in prayertimepage the widget   Column(
//                               children:
//                                   prayerTimes
//                                       .where(
//                                         (prayer) => prayer.name != "الشروق",
//                                       )
//                                       .map(
//                                         (prayer) => PrayerTimeWidget(
//                                           isPrayerNext: prayer.isActive,
//                                           prayerTime: prayer.time,
//                                           prayerName: prayer.name,
//                                           prayerIcon:
//                                               prayer.isActive
//                                                   ? prayer.iconAvtive
//                                                   : prayer.iconDisAvtive,
//                                         ),
//                                       )
//                                       .toList(),
//                             ),

// it shows the next prayer are active is it right ??