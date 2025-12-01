import 'dart:io';

import 'package:cfc_student_app/Controllers/ProductsController.dart';
import 'package:cfc_student_app/Others/HeadingText.dart';
import 'package:cfc_student_app/Others/HeadingTextW600.dart';
import 'package:cfc_student_app/Others/Headingdescription.dart';
import 'package:cfc_student_app/Models/Product.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_viewer/photo_viewer.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  late List<Product> items;
  ProductsController controller = Get.put(ProductsController());
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getFeeRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(9.0),
                  child: HeadingText(
                      text: "Products", size: 22.0, centerAlign: false),
                ),
                isLoading
                    ? Center(
                        child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ))
                    : items.length > 0
                        ? Expanded(
                            child: GridView.count(
                              crossAxisCount: 2, // Number of columns
                              padding: const EdgeInsets.all(8),
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              children: List.generate(items.length, (index) {
                                return _buildItem(items[index]);
                              }),
                            ),
                          )
                        : Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 32),
                              child: Headingdescription(
                                  text: "No Records Found",
                                  centerAlign: false,
                                  size: 16),
                            ),
                          ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildItem(Product product) {
    return GestureDetector(
      onTap: () {
        downloadAndShareImage("${Commons.host}/Apis/${product.image!}");
      },
      child: Card(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(MyColors.midGrayColor), width: 0.5),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: double.infinity,
                height: 200,
                child: PhotoViewerImage(
                  imageUrl: '${Commons.host}/Apis/${product.image!}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            HeadingTextW600(
              text: product.name ?? "N/A",
              centerAlign: false,
              size: 20.0,
              color: MyColors.blackColor,
            ),
            const SizedBox(height: 4.0),
            Headingdescription(
              text: product.desc ?? "N/A",
              centerAlign: false,
              size: 14.0,
            ),
            const SizedBox(height: 6.0),
            GestureDetector(
              onTap: () {
                Fluttertoast.showToast(msg: "fff");
                downloadAndShareImage("${Commons.host}/Apis/${product.image!}");
              },
              child: HeadingTextW600(
                text: "Rs ${product.price ?? "N/A"}",
                centerAlign: false,
                size: 17.0,
                color: MyColors.themeYellowColor,
              ),
            ),
            ElevatedButton(
                onPressed: () {
                  Fluttertoast.showToast(msg: "fff");
                  downloadAndShareImage(
                      "${Commons.host}/Apis/${product.image!}");
                },
                child: Text("data"))
          ],
        ),
      ),
    );
  }

  void getFeeRecords() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getString('id')!;
    items = await controller.pleaseGetPoducts();
    if (items != null) {
      setState(() {
        items = items.reversed.toList();
        isLoading = false;
      });
    } else {
      Fluttertoast.showToast(msg: "Error");
    }
  }

  Future<void> downloadAndShareImage(String imageUrl) async {
    try {
      // Download the image
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;

        // Get temporary directory
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/shared_image.jpg');

        // Write the image to file
        await file.writeAsBytes(bytes);

        // Share the file
        await Share.shareXFiles([XFile(file.path)], text: "Check this out!");
      } else {
        print("Image download failed with status: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }
  }
}
