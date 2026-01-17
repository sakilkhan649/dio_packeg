import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../Dio/dio_models.dart';

class Diohomepage extends StatefulWidget {
  const Diohomepage({super.key});

  @override
  State<Diohomepage> createState() => _DiohomepageState();
}

class _DiohomepageState extends State<Diohomepage> {
  /// for dio

  Cart? cart;
  Future<void> getData() async {
    String apiUrl = "https://dummyjson.com/carts";
    try {
      Response response = await Dio().get(apiUrl);
      print(response.data);
      if (response.data != null) {
        setState(() {
          cart = Cart.fromJson(response.data);
        });
      } else {
        throw Exception('Api response is null or in an unexpected format');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  void initState() {
    getData();
    super.initState();
  }
  //this json is complex json

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Dio'),
        centerTitle: true,
      ),
      body: cart == null
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              itemCount: cart!.carts!.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return Material(
                  borderRadius: BorderRadius.circular(20),
                  elevation: 5,
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Image.network(
                        cart!.carts![index].products![0].thumbnail ?? "",
                        height: 140,
                        width: 200,
                      ),
                      Text(
                        cart!.carts![index].products![0].title ?? "",
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
