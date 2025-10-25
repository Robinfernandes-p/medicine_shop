import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../AnimatedNotification.dart';
import '../data/category_data.dart';
import 'CartController.dart';

void showMedicineDialog(
    BuildContext context,
    Map<String, String> medicine,
    CartController cartController,
    String category,
    ) {
  int quantity = 1;
  bool useBoxPrice = false;
  bool hasUploadedPrescription = false;
  File? uploadedPrescriptionFile;

  double parsePrice(String? price) {
    return double.tryParse((price ?? "0").replaceAll("₹", "").trim()) ?? 0.0;
  }

  double stripePrice = parsePrice(medicine['stripePrice'] ?? medicine['price']);
  double boxPrice = parsePrice(medicine['boxPrice']);

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }

  Future<void> _pickPrescription() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      uploadedPrescriptionFile = File(image.path);
      hasUploadedPrescription = true;
    }
  }

  List<Map<String, String>> getRelatedMedicines() {
    List<Map<String, String>> relatedMedicines = [];
    if (categoryData.containsKey(category)) {
      relatedMedicines = categoryData[category]!
          .where((med) => med['name'] != medicine['name'])
          .toList();
    }
    return relatedMedicines;
  }

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          double basePrice = useBoxPrice ? boxPrice : stripePrice;
          double screenWidth = MediaQuery.of(context).size.width;
          double screenHeight = MediaQuery.of(context).size.height;
          bool isTablet = screenWidth > 600;

          double fontSize = screenWidth < 600 ? 14 : 18;
          double priceFontSize = screenWidth < 600 ? 22 : 26;
          double buttonFontSize = screenWidth < 600 ? 16 : 18;

          List<Map<String, String>> relatedMedicines = getRelatedMedicines();

          return ZoomIn(
            duration: const Duration(milliseconds: 500),
            child: Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: screenHeight * 0.03,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Container(
                width: screenWidth * 0.9,
                height: screenHeight * 0.85,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF1E3C72),
                      Color(0xFF2A5298),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    // HEADER IMAGE + NAME
                    Expanded(
                      flex: 3,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                        child: Stack(
                          children: [
                            Hero(
                              tag: medicine['name'] ?? "",
                              child: Image.asset(
                                medicine['imageUrl'] ?? "",
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Container(
                              color: Colors.black45,
                              alignment: Alignment.center,
                              child: FadeInDown(
                                child: Text(
                                  medicine['name'] ?? "",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: fontSize * 2,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // SCROLLABLE DETAILS
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.03),
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Price Selector
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  _priceOption(
                                    title: "Stripe",
                                    price: stripePrice,
                                    selected: !useBoxPrice,
                                    onTap: () =>
                                        setState(() => useBoxPrice = false),
                                  ),
                                  _priceOption(
                                    title: "Box",
                                    price: boxPrice,
                                    selected: useBoxPrice,
                                    onTap: () =>
                                        setState(() => useBoxPrice = true),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),

                              // Order of Information
                              _infoCard(
                                "📖 Description",
                                medicine['description'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "💊 Suggested Tablets",
                                medicine['suggestedTablets'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "📝 Dose",
                                medicine['dose'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "⚠️ Side Effects",
                                medicine['sideEffects'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "👨‍⚕️ Pharmacist Support",
                                medicine['pharmacistSupport'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "🔄 Alternatives",
                                medicine['alternativeBrands'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "👶 Age Consultation",
                                medicine['ageConsultation'],
                                fontSize: fontSize,
                              ),
                              _infoCard(
                                "💬 Tablet Consultation",
                                medicine['tabletConsultation'],
                                fontSize: fontSize,
                              ),

                              // Links Section
                              _infoCard(
                                "🌍 Website",
                                medicine['website'],
                                isLink: true,
                                fontSize: fontSize,
                                onTap: _launchURL,
                              ),
                              _infoCard(
                                "📍 Location",
                                medicine['googleMapLink'],
                                isLink: true,
                                fontSize: fontSize,
                                onTap: _launchURL,
                              ),
                              _infoCard(
                                "📞 Contact",
                                "tel:${medicine['contactNumber']}",
                                isLink: true,
                                fontSize: fontSize,
                                onTap: _launchURL,
                              ),
                              _infoCard(
                                "📧 Email",
                                "mailto:${medicine['email']}",
                                isLink: true,
                                fontSize: fontSize,
                                onTap: _launchURL,
                              ),

                              const SizedBox(height: 20),

                              // Suggestions Section
                              if (relatedMedicines.isNotEmpty) ...[
                                Text(
                                  "Related Medicines",
                                  style: TextStyle(
                                    fontSize: fontSize * 1.2,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 150,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: relatedMedicines.length,
                                    itemBuilder: (context, index) {
                                      final relatedMedicine =
                                      relatedMedicines[index];
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.pop(context);
                                          showMedicineDialog(
                                            context,
                                            relatedMedicine,
                                            cartController,
                                            category,
                                          );
                                        },
                                        child: Container(
                                          width: 120,
                                          margin:
                                          const EdgeInsets.only(right: 10),
                                          decoration: BoxDecoration(
                                            color:
                                            Colors.white.withOpacity(0.1),
                                            borderRadius:
                                            BorderRadius.circular(10),
                                          ),
                                          child: Column(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                BorderRadius.circular(10),
                                                child: Image.asset(
                                                  relatedMedicine['imageUrl'] ??
                                                      "",
                                                  height: 80,
                                                  width: 120,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                relatedMedicine['name'] ?? "",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: fontSize * 0.8,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textAlign: TextAlign.center,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Text(
                                                "₹ ${relatedMedicine['stripePrice'] ?? '0'}",
                                                style: TextStyle(
                                                  color: Colors.amberAccent,
                                                  fontSize: fontSize * 0.7,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],

                              // Prescription Upload Button
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 10,
                                children: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orangeAccent,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.05,
                                        vertical: screenHeight * 0.02,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      elevation: 10,
                                    ),
                                    onPressed: () async {
                                      await _pickPrescription();
                                      setState(() {});
                                    },
                                    icon: const Icon(
                                      Icons.upload_file,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      "Upload Prescription",
                                      style: TextStyle(
                                        fontSize: buttonFontSize,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (uploadedPrescriptionFile != null)
                                    Flexible(
                                      child: Text(
                                        "Prescription Uploaded!",
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontSize: fontSize,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 20),

                              // Quantity Selector
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.remove_circle,
                                      color: Colors.redAccent,
                                      size: 36,
                                    ),
                                    onPressed: () {
                                      if (quantity > 1) {
                                        setState(() => quantity--);
                                      }
                                    },
                                  ),
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 300),
                                    child: Text(
                                      "$quantity",
                                      key: ValueKey(quantity),
                                      style: TextStyle(
                                        fontSize: fontSize * 2,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: Colors.greenAccent,
                                      size: 36,
                                    ),
                                    onPressed: () => setState(() => quantity++),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // FOOTER
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: screenHeight * 0.02,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.85),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(25),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "₹ ${(basePrice * quantity).toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: priceFontSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.amberAccent,
                            ),
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurpleAccent,
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.05,
                                vertical: screenHeight * 0.02,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              elevation: 10,
                            ),
                            onPressed: () {
                              if (hasUploadedPrescription) {
                                cartController.addToCart({
                                  'name': medicine['name'] ?? "",
                                  'imageUrl': medicine['imageUrl'] ?? "",
                                  'price': basePrice.toString(),
                                  'boxPrice': medicine['boxPrice'] ?? "",
                                  'stripePrice': medicine['stripePrice'] ?? "",
                                  'suggestedTablets':
                                  medicine['suggestedTablets'] ?? "",
                                  'description': medicine['description'] ?? "",
                                  'sideEffects': medicine['sideEffects'] ?? "",
                                  'dose': medicine['dose'] ?? "",
                                }, quantity);

                                Navigator.pop(context);

                                showAnimatedNotification(
                                  context,
                                  message:
                                  "${medicine['name']} added to cart (x$quantity)",
                                  icon: Icons.shopping_cart,
                                  color: Colors.green,
                                );
                              } else {
                                showAnimatedNotification(
                                  context,
                                  message: "Please upload a prescription first!",
                                  icon: Icons.error,
                                  color: Colors.red,
                                );
                              }
                            },
                            icon: const Icon(
                              Icons.shopping_cart,
                              color: Colors.white,
                            ),
                            label: Text(
                              "Add to Cart",
                              style: TextStyle(
                                fontSize: buttonFontSize,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

Widget _priceOption({
  required String title,
  required double price,
  required bool selected,
  required Function onTap,
}) {
  return GestureDetector(
    onTap: () => onTap(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? Colors.deepPurpleAccent : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: selected ? Colors.white : Colors.grey),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              color: selected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "₹ ${price.toStringAsFixed(2)}",
            style: TextStyle(
              color: selected ? Colors.white : Colors.grey,
              fontSize: 16,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _infoCard(
    String title,
    String? content, {
      bool isLink = false,
      Function? onTap,
      double? fontSize,
    }) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: fontSize ?? 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        isLink
            ? GestureDetector(
          onTap: () => onTap?.call(content ?? ""),
          child: Text(
            content ?? "",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: fontSize ?? 16,
              decoration: TextDecoration.underline,
            ),
          ),
        )
            : Expanded(
          child: Text(
            content ?? "Not available",
            style: TextStyle(color: Colors.white, fontSize: fontSize ?? 16),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}