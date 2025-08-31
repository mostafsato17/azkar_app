import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:islamic_project/Controller/HomeControllers/PrayrsTimeController.dart';

abstract class Homepagecontroller extends GetxController {}  

class HomepagecontrollerTemp extends Homepagecontroller {
  String? link;
  String? calendarlink;
  String? time;
  DateTime? today;
  PrayrstimecontrollerTemp? prayerController;

  Map<String, dynamic>? responseBody;
  Map<String, dynamic>? calendarresponseBody;

  bool isLoading = false;
  bool isLoadingCalendar = false;
  bool hasTimedOut = false;

  bool get isDataLoaded =>
      !isLoading &&
      !isLoadingCalendar &&
      responseBody != null &&
      calendarresponseBody != null &&
      calendarresponseBody!["data"] != null;

  bool get isAnyLoading => isLoading || isLoadingCalendar;

  @override
  void onInit() async {
    super.onInit();
    prayerController = Get.put(PrayrstimecontrollerTemp());
    Future.delayed(Duration(seconds: 15), () {
      hasTimedOut = true;
      update();
    });
    try {
      await getUserLocation();
      await waitingForTheData();
      await Future.wait([fetchPrayerTimes(), fetchCalenderTimes()]);
      print("Data loaded successfully");
    } catch (e) {
      print("Error initializing controller: $e");
    } finally {
      update();
    }
  }

  Future<void> fetchPrayerTimes() async {
    isLoading = true;
    update();

    try {
      if (link == null) {
        throw Exception('Prayer times link is not initialized');
      }

      final response = await http
          .get(Uri.parse(link!))
          .timeout(
            Duration(seconds: 15),
            onTimeout: () {
              throw TimeoutException('The request timed out');
            },
          );

      if (response.statusCode == 200) {
        responseBody = json.decode(response.body);
        print("Prayer times loaded successfully");
      } else {
        print("Failed to load prayer times: ${response.statusCode}");
        responseBody = null;
        throw Exception('Failed to load prayer times: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching prayer times: $e");
      responseBody = null;
      rethrow;
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchCalenderTimes() async {
    isLoadingCalendar = true;
    update();
    try {
      if (calendarlink == null) {
        throw Exception('Calendar link is not initialized');
      }

      final response = await http
          .get(Uri.parse(calendarlink!))
          .timeout(
            Duration(seconds: 15),
            onTimeout: () {
              throw TimeoutException('The request timed out');
            },
          );

      if (response.statusCode == 200) {
        calendarresponseBody = json.decode(response.body);
        print("Calendar times loaded successfully");
      } else {
        print("Failed to load calendar times: ${response.statusCode}");
        calendarresponseBody = null;
        throw Exception(
          'Failed to load calendar times: ${response.statusCode}',
        );
      }
    } catch (e) {
      print("Error fetching calendar times: $e");
      calendarresponseBody = null;
      rethrow;
    } finally {
      isLoadingCalendar = false;
      update();
    }
  }

  Future<void> debugNetworkAndLocation() async {
    print("=== DEBUG INFO ===");

    // Check internet connectivity
    try {
      final response = await http
          .get(Uri.parse('https://www.google.com'))
          .timeout(Duration(seconds: 5));
      print(
        "Internet connectivity: ${response.statusCode == 200 ? 'OK' : 'FAILED'}",
      );
    } catch (e) {
      print("Internet connectivity: FAILED - $e");
    }

    // Check location services
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      print("Location services enabled: $serviceEnabled");

      LocationPermission permission = await Geolocator.checkPermission();
      print("Location permission: $permission");

      if (serviceEnabled && permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low,
        ).timeout(Duration(seconds: 5));
        print("Current position: ${position.latitude}, ${position.longitude}");
      }
    } catch (e) {
      print("Location check failed: $e");
    }

    print(
      "City: ${prayerController?.city}, Country: ${prayerController?.country}",
    );
    print("Prayer API URL: $link");
    print("Calendar API URL: $calendarlink");
    print("==================");
  }

  Future<void> getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('Location services are disabled on the device');
        await Geolocator.openLocationSettings();
        throw Exception(
          'Location services are disabled. Please enable them and try again.',
        );
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('Location permissions are denied by the user');
          throw Exception(
            'Location permissions are denied. Please grant location permissions to the app.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        throw Exception(
          'Location permissions are permanently denied. Please enable them in device settings.',
        );
      }
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        ).timeout(Duration(seconds: 10));
      } catch (e) {
        print("High accuracy failed, trying medium: $e");
        try {
          position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.medium,
          ).timeout(Duration(seconds: 10));
        } catch (e) {
          print("Medium accuracy failed, trying low: $e");
          position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low,
          ).timeout(Duration(seconds: 10));
        }
      }

      print('Position obtained: ${position.latitude}, ${position.longitude}');

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      ).timeout(Duration(seconds: 15));

      if (placemarks.isEmpty) {
        throw Exception('Could not determine location details');
      }

      Placemark place = placemarks[0];

      // Try multiple fields for city
      prayerController!.city =
          place.locality ??
          place.subAdministrativeArea ??
          place.administrativeArea ??
          place.subLocality ??
          '';

      prayerController!.country = place.country ?? '';

      print(
        'Location details - City: ${prayerController!.city}, Country: ${prayerController!.country}',
      );

      if (prayerController!.city.isEmpty || prayerController!.country.isEmpty) {
        throw Exception('Could not determine city or country from location');
      }
      //   print('Getting current position...');
      //   Position position = await Geolocator.getCurrentPosition(
      //     desiredAccuracy: LocationAccuracy.high,
      //   ).timeout(
      //     Duration(seconds: 10),
      //     onTimeout: () {
      //       throw TimeoutException('Getting location timed out');
      //     },
      //   );

      //   print(
      //     'Getting placemarks for coordinates: ${position.latitude}, ${position.longitude}',
      //   );
      //   List<Placemark> placemarks = await placemarkFromCoordinates(
      //     position.latitude,
      //     position.longitude,
      //   ).timeout(
      //     Duration(seconds: 10),
      //     onTimeout: () {
      //       throw TimeoutException('Getting placemarks timed out');
      //     },
      //   );

      //   if (placemarks.isEmpty) {
      //     print('No placemarks found for the coordinates');
      //     throw Exception('Could not determine your location. Please try again.');
      //   }

      //   Placemark place = placemarks[0];
      //   prayerController!.city =
      //       place.locality ??
      //       place.subAdministrativeArea ??
      //       place.administrativeArea ??
      //       '';
      //   prayerController!.country = place.country ?? '';

      //   if (prayerController!.city.isEmpty || prayerController!.country.isEmpty) {
      //     print(
      //       'City or country is empty. City: ${prayerController!.city}, Country: ${prayerController!.country}',
      //     );
      //     throw Exception(
      //       'Could not determine your city or country. Please try again.',
      //     );
      //   }

      //   print(
      //     'Location obtained successfully - City: ${prayerController!.city}, Country: ${prayerController!.country}',
      //   );
    } catch (e) {
      print('Error in getUserLocation: $e');
      rethrow;
    }
  }

  Future<void> waitingForTheData() async {
    try {
      int attempts = 0;
      while ((prayerController!.city.isEmpty ||
              prayerController!.country.isEmpty) &&
          attempts < 10) {
        await Future.delayed(Duration(milliseconds: 500));
        attempts++;
        print('Waiting for location data... Attempt $attempts');
      }

      if (prayerController!.city.isEmpty || prayerController!.country.isEmpty) {
        throw Exception('Failed to get location data after multiple attempts');
      }

      today = DateTime.now();
      time = "${today!.hour}:${today!.minute.toString().padLeft(2, '0')}";

      link =
          'https://api.aladhan.com/v1/timingsByCity/${today!.day.toString().padLeft(2, '0')}-${today!.month.toString().padLeft(2, '0')}-${today!.year}?city=${prayerController!.city}&country=${prayerController!.country}&method=1';
      calendarlink =
          'https://api.aladhan.com/v1/timingsByAddress/${today!.day.toString().padLeft(2, '0')}-${today!.month.toString().padLeft(2, '0')}-${today!.year}?address=${prayerController!.city},${prayerController!.country}';

      print('Generated API URLs:');
      print('Prayer times URL: $link');
      print('Calendar URL: $calendarlink');
    } catch (e) {
      print('Error in waitingForTheData: $e');
      rethrow;
    }
  }

  Future<void> retryFetchingData() async {
    isLoading = true;
    isLoadingCalendar = true;
    hasTimedOut = false;
    update();
    await debugNetworkAndLocation();

    try {
      await getUserLocation();
      await waitingForTheData();

      await Future.wait([fetchPrayerTimes(), fetchCalenderTimes()]).timeout(
        Duration(seconds: 15),
        onTimeout: () {
          throw TimeoutException('Data fetching timed out');
        },
      );
    } catch (e) {
      print("Retry failed: $e");
    } finally {
      hasTimedOut = true;
      update();
    }
  }
}
