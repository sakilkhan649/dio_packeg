import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../Controller/ApiController.dart';
import '../Dio/dio_models.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});

  final CartController controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dio', style: TextStyle(color: Colors.black)),
        centerTitle: true,

        /// 🧼 Remove tint effect
        surfaceTintColor: Colors.transparent,

        /// 🔇 Remove elevation (no shadow)
        elevation: 0,

        /// 🧼 Prevent elevation on scroll
        scrolledUnderElevation: 0,

        /// 🛑 No shadow effect even when scrolling
        shadowColor: Colors.transparent,

        /// ✅ Keeps status bar icons dark (you can change to .light if needed)
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.cart.value == null ||
              controller.cart.value!.carts == null) {
            return const Center(child: Text("No carts found"));
          }

          return GridView.builder(
            itemCount: controller.cart.value!.carts!.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final carts = controller.cart.value!.carts![index];
              final product =
                  carts.products != null && carts.products!.isNotEmpty
                  ? carts.products![0]
                  : Products();

              return Material(
                borderRadius: BorderRadius.circular(20),
                elevation: 5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      product.thumbnail ?? "",
                      height: 140,
                      width: 200,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                    ),
                    Text(
                      product.title ?? "",
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
