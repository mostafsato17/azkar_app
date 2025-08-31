import 'package:get/get.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationData {
  final String city;
  final String country;

  LocationData({required this.city, required this.country});

  @override
  String toString() => "$city, $country";
}

abstract class Prayrstimecontroller extends GetxController {}

class PrayrstimecontrollerTemp extends Prayrstimecontroller {
  String city = '';
  String country = '';
  String locationInfo = 'Press button to start';
  bool isLoading = false;
  StreamSubscription<Position>? _positionStream;
  @override
  void onInit() {
    onitialData();
    super.onInit();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }

  onitialData() async {
    startLocationTracking();
    update();
  }

  Future<void> startLocationTracking() async {
    isLoading = true;

    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      locationInfo = 'Location services are disabled.';
      isLoading = false; 
      update();
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        locationInfo = 'Location permissions are denied';
        isLoading = false;
        update();
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      locationInfo = 'Location permissions are permanently denied.';
      isLoading = false;
      update();
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition();
      final locData = await _getCityCountry(
        position.latitude,
        position.longitude,
      );
      city = locData.city;
      country = locData.country;
      locationInfo = '$city, $country';
    } catch (e) {
      locationInfo = 'Error getting location: $e';
    }

    isLoading = false;
    update();
  }

  Future<LocationData> _getCityCountry(double lat, double lng) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isEmpty) {
        return LocationData(city: 'Unknown city', country: 'Unknown country');
      }

      final place = placemarks.first;
      return LocationData(
        city: place.locality ?? 'Unknown city',
        country: place.country ?? 'Unknown country',
      );
    } catch (e) {
      return LocationData(city: 'Error', country: 'Error');
    }
  }
}
