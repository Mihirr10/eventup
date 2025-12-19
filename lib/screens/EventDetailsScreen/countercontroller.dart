import 'package:get/state_manager.dart';

class Countercontroller extends GetxController {
  final regularPriceTicket = 1.obs;
  final premiumPriceTicket = 1.obs;
  final isPremiumSelected = false.obs;
  final isRegularSelected = false.obs;
  final totalTicket = 1.obs;
  final selectedTicketTitle = ''.obs;
  void selectPremium() {
    isPremiumSelected.value = true;
    isRegularSelected.value = false;
    selectedTicketTitle.value = 'Premium Price';
  }

  void selectRegular() {
    isRegularSelected.value = true;
    isPremiumSelected.value = false;
    selectedTicketTitle.value = 'Regular Price';
  }

  void incrementRegular() {
    regularPriceTicket.value++;
    totalTicket.value++;
  }

  void decrementRegular() {
    if (regularPriceTicket.value > 1) {
      regularPriceTicket.value--;
      totalTicket.value--;
    }
  }

  void incrementPremium() {
    premiumPriceTicket.value++;
    totalTicket.value++;
  }

  void decrementPremium() {
    if (premiumPriceTicket.value > 1) {
      premiumPriceTicket.value--;
      totalTicket.value--;
    }
  }
}
