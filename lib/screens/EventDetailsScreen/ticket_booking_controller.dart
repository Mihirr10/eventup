import 'package:get/state_manager.dart';

class TicketBookingController extends GetxController {
  final regularPriceTicket = 1.obs;
  final silverPriceTicket = 1.obs;
  final goldPriceTicket = 1.obs;

  final isRegularSelected = false.obs;
  final isSilverSelected = false.obs;
  final isGoldSelected = false.obs;

  final regularPrice = 0.obs;
  final silverPrice = 0.obs;
  final goldPrice = 0.obs;

  void setPrices({
    required num regular,
    required num silver,
    required num gold,
  }) {
    regularPrice.value = regular.toInt();
    silverPrice.value = silver.toInt();
    goldPrice.value = gold.toInt();
  }

  String get ticketBreakdown {
    List<String> parts = [];

    if (isRegularSelected.value) {
      parts.add('R:${regularPriceTicket.value}');
    }
    if (isSilverSelected.value) {
      parts.add('S:${silverPriceTicket.value}');
    }
    if (isGoldSelected.value) {
      parts.add('G:${goldPriceTicket.value}');
    }

    return parts.join('  ');
  }

  Map<String, dynamic> get selectedTicketsPayload {
    return {
      'regular': isRegularSelected.value ? regularPriceTicket.value : 0,
      'silver': isSilverSelected.value ? silverPriceTicket.value : 0,
      'gold': isGoldSelected.value ? goldPriceTicket.value : 0,
    };
  }

  void toggleRegular() {
    isRegularSelected.value = !isRegularSelected.value;
  }

  void toggleSilver() {
    isSilverSelected.value = !isSilverSelected.value;
  }

  void toggleGold() {
    isGoldSelected.value = !isGoldSelected.value;
  }

  void incrementRegular() => regularPriceTicket.value++;
  void decrementRegular() {
    if (regularPriceTicket.value > 1) regularPriceTicket.value--;
  }

  void incrementSilver() => silverPriceTicket.value++;
  void decrementSilver() {
    if (silverPriceTicket.value > 1) silverPriceTicket.value--;
  }

  void incrementGold() => goldPriceTicket.value++;
  void decrementGold() {
    if (goldPriceTicket.value > 1) goldPriceTicket.value--;
  }

  int get regularTotal => isRegularSelected.value
      ? regularPriceTicket.value * regularPrice.value
      : 0;

  int get silverTotal =>
      isSilverSelected.value ? silverPriceTicket.value * silverPrice.value : 0;

  int get goldTotal =>
      isGoldSelected.value ? goldPriceTicket.value * goldPrice.value : 0;

  int get totalPrice => regularTotal + silverTotal + goldTotal;

  int get totalTickets {
    int total = 0;
    if (isRegularSelected.value) total += regularPriceTicket.value;
    if (isSilverSelected.value) total += silverPriceTicket.value;
    if (isGoldSelected.value) total += goldPriceTicket.value;
    return total;
  }

  bool get hasAnySelection =>
      isRegularSelected.value || isSilverSelected.value || isGoldSelected.value;

  void cancelTicket(Map<String, dynamic> ticket) {}
}
