import 'package:get/state_manager.dart';

class Countercontroller extends GetxController {
  final regularPriceTicket = 1.obs;
  final premiumPriceTicket = 1.obs;

  final isPremiumSelected = false.obs;
  final isRegularSelected = false.obs;

  void selectPremium() {
    isPremiumSelected.value = true;
    isRegularSelected.value = false;
  }

  void selectRegular() {
    isRegularSelected.value = true;
    isPremiumSelected.value = false;
  }

  void incrementRegular() {
    regularPriceTicket.value++;
  }

  void decrementRegular() {
    if (regularPriceTicket.value > 1) {
      regularPriceTicket.value--;
    }
  }

  void incrementPremium() {
    premiumPriceTicket.value++;
  }

  void decrementPremium() {
    if (premiumPriceTicket.value > 1) {
      premiumPriceTicket.value--;
    }
  }
}
