import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../Dio/dio_models.dart'; // তোমার Cart, Carts, Products Model এখান থেকে আসবে

class CartController extends GetxController {
  /// Holds the cart data
  Rx<Cart?> cart = Rx<Cart?>(null);

  /// Loading indicator
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    const String apiUrl = "https://dummyjson.com/carts";

    try {
      final response = await Dio().get(apiUrl);

      if (response.statusCode == 200) {
        final data = response.data;

        if (data is Map<String, dynamic>) {
          cart.value = Cart.fromJson(data);
        } else {
          print("⚠️ Response format mismatch: Expected Map<String, dynamic>");
        }
      } else {
        print("❌ API Error: ${response.statusCode}");
      }
    } catch (e) {
      print("❗ Exception occurred: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
