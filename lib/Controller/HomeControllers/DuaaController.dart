import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Duaacontroller extends GetxController {
  List<dynamic>? responseDuaaBody; // Changed from Map to List 
  List Duaas = [];

  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    fetchAzkar(); // Automatically fetch data when controller is initialized
  }

  Future<void> fetchAzkar() async {
    isLoading = true;
    update();

    try {
      final response = await http.get(
        Uri.parse(
          'https://raw.githubusercontent.com/mostafsato17/azkar/main/duaa.json',
        ),
      );

      if (response.statusCode == 200) {
        // Parse as List instead of Map
        responseDuaaBody = json.decode(response.body) as List<dynamic>;
        print("Duaa data loaded successfully - ${responseDuaaBody!.length} items");
      } else {
        print("Failed to load from network. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error loading from network: $e");
    } finally {
      isLoading = false;
      update();
    }
  }
}