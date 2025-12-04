import 'package:get/get.dart';
import 'package:eventup/screens/FavoriteScreen/favoritecontroller.dart';

class FavoriteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}
