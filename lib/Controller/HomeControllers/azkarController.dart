import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:islamic_project/Core/services/servises.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_masaa.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_nawm.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_sabah.dart';

abstract class Azkarcontroller extends GetxController {}

class AzkarcontrollerTemp extends Azkarcontroller { 
  Map<String, dynamic>? responseBody;
  Map<String, dynamic>? responseBodyOffline;
  Myservicec myservicec = Get.find();
  List combinedAzkar = [];
  List specificAzkar = [];
  List<String> favorites = [];
  Map<String, bool> favoritePage = {}; 

  bool isLoading = true;
  bool hasTimedOut = false;

  @override
  void onInit() async {
    super.onInit();

    Future.delayed(Duration(seconds: 15), () {
      hasTimedOut = true;
      update();
    });
    await loadFavorites();
    await fetchAzkar();
  }

  Future<void> loadFavorites() async {
    try {
      favorites = myservicec.sharedd.getStringList("favorite") ?? [];
      print("Loaded favorites: $favorites");
      update();
    } catch (e) {
      print("Error loading favorites: $e");
      favorites = [];
    }
  }

  Future<void> saveFavorites() async {
    try {
      await myservicec.sharedd.setStringList("favorite", favorites);
      print("Favorites saved: $favorites");
    } catch (e) {
      print("Error saving favorites: $e");
    }
  }

  Future<void> saveFavoriteAzkar(Map<String, dynamic> azkar) async {
    try {
      String azkarJson = json.encode(azkar);
      await myservicec.sharedd.setString("azkar_${azkar['id']}", azkarJson);
      print("Azkar saved: ${azkar['id']}");
    } catch (e) {
      print("Error saving azkar: $e");
    }
  }

  Map<String, dynamic>? loadFavoriteAzkar(String id) {
    try {
      String? azkarJson = myservicec.sharedd.getString("azkar_$id");
      if (azkarJson != null) {
        return json.decode(azkarJson);
      }
    } catch (e) {
      print("Error loading azkar $id: $e");
    }
    return null;
  }

  Future<void> removeFavoriteAzkar(String id) async {
    try {
      await myservicec.sharedd.remove("azkar_$id");
      print("Azkar removed: $id");
    } catch (e) {
      print("Error removing azkar: $e");
    }
  }

  void toggleFavorite(String id) async {
    if (favorites.contains(id)) {
      favorites.remove(id);
      await removeFavoriteAzkar(id);
    } else {
      favorites.add(id);

      var azkar = combinedAzkar.firstWhere(
        (item) => item['id'].toString() == id,
        orElse: () => null,
      );

      if (azkar != null) {
        await saveFavoriteAzkar(azkar);
      }
    }

    await saveFavorites();
    await loadFavoritesFromLocal();
    update();
  }

  bool isFavorited(String id) {
    return favorites.contains(id);
  }

  Future<void> loadFavoritesFromLocal() async {
    try {
      specificAzkar.clear();

      for (String id in favorites) {
        Map<String, dynamic>? azkar = loadFavoriteAzkar(id);
        if (azkar != null) {
          specificAzkar.add(azkar);
        }
      }

      print("Loaded ${specificAzkar.length} favorite azkar from local storage");
      update();
    } catch (e) {
      print("Error loading favorites from local: $e");
    }
  }

  Future<void> fetchAzkar() async {
    isLoading = true;
    update();

    try {
      final response = await http.get(
        Uri.parse(
          'https://raw.githubusercontent.com/mostafsato17/azkar/main/azkar4.json',
        ),
      );

      if (response.statusCode == 200) {
        responseBody = json.decode(response.body);
        print("Prayer times loaded successfully");

        if (responseBody != null && responseBody!.length > 1) {
          combinedAzkar = [
            ...responseBody!['أذكار الصباح'],
            ...responseBody!['أذكار المساء'],
            ...responseBody!['أذكار النوم'],
            ...responseBody!['أذكار بعد السلام من الصلاة المفروضة'],
            ...responseBody!['أذكار الاستيقاظ'],
          ];

          await loadFavoritesFromLocal();
        } else {
          print("The azkar data is not available or doesn't have enough items");
        }
      } else {
        print("Failed to load from network. Loading from local storage...");
        await loadFavoritesFromLocal();
      }
    } catch (e) {
      print("Error loading from network: $e");

      await loadFavoritesFromLocal();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> clearAllFavorites() async {
    try {
      for (String id in favorites) {
        await removeFavoriteAzkar(id);
      }

      favorites.clear();
      specificAzkar.clear();
      await saveFavorites();

      update();
      print("All favorites cleared");
    } catch (e) {
      print("Error clearing favorites: $e");
    }
  }

  void selecInFavorite(int value) {
    myservicec.sharedd.setStringList("favorite", [value.toString()]);
    update();
  }

  Future<void> removeValueFromStringList(String valueToRemove) async {
    List<String>? currentList = myservicec.sharedd.getStringList("favorite");

    if (currentList != null) {
      currentList.remove(valueToRemove);
      await myservicec.sharedd.setStringList("favorite", currentList);
    }
  }

  int dddd(String xxx, int num) {
    int count = 1;
    return count;
  }

  goToAzkarSbaha() {
    Get.to(AzkarSabah());
    update();
  }

  goToAzkarMassa() {
    Get.to(AzkarMasaa());
    update();
  }

  goToAzkarNawm() {
    Get.to(AzkarNawm());
    update();
  }
}
