import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:presai/homepage%20butons/CustomHomePage.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:presai/homepage%20butons/CartController.dart';

class ConfirmationPage extends StatelessWidget {
  final double totalAmount;
  final String paymentMethod;
  final List<Map<String, dynamic>> orderedItems;
  final Map<String, String> userDetails; // Added userDetails parameter

  const ConfirmationPage({
    Key? key,
    required this.totalAmount,
    required this.paymentMethod,
    required this.orderedItems,
    required this.userDetails, // Added to constructor
  }) : super(key: key);

  // 📄 Generate PDF Invoice
  Future<void> _generateAndOpenPDF(BuildContext context) async {
    final pdf = pw.Document();

    final orderId = DateTime.now().millisecondsSinceEpoch.toString();
    final deliveryDate = DateFormat('dd MMM yyyy').format(DateTime.now().add(const Duration(days: 3)));

    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) => [
          pw.Text(
            "Order Confirmation",
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text("Order ID: $orderId"),
          pw.Text("Estimated Delivery: $deliveryDate"),
          pw.SizedBox(height: 20),

          // User Details
          pw.Text(
            "User Details",
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.Text("Name: ${userDetails['name'] ?? 'N/A'}"),
          pw.Text("Medicine: ${userDetails['medicine'] ?? 'N/A'}"),
          pw.Text("Blood Group: ${userDetails['bloodGroup'] ?? 'N/A'}"),
          pw.Text("Address: ${userDetails['address'] ?? 'N/A'}"),
          pw.Text("Phone: ${userDetails['phone'] ?? 'N/A'}"),
          pw.SizedBox(height: 20),

          // Payment Summary
          pw.Text(
            "Payment Summary",
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.Text("Total Paid: ₹${totalAmount.toStringAsFixed(2)}"),
          pw.Text("Payment Method: $paymentMethod"),
          pw.SizedBox(height: 20),

          // Ordered Medicines
          pw.Text(
            "Ordered Medicines",
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 10),
          ...orderedItems.map(
                (item) => pw.Container(
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "• ${item['name'] ?? 'Unknown Medicine'}",
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                  if (item['dose'] != null)
                    pw.Text("Dose: ${item['dose']}"),
                  if (item['stripePrice'] != null)
                    pw.Text("Stripe Price: ₹${item['stripePrice']}"),
                  if (item['boxPrice'] != null)
                    pw.Text("Box Price: ₹${item['boxPrice']}"),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File("${output.path}/invoice.pdf");
    await file.writeAsBytes(await pdf.save());

    // Open PDF
    await OpenFilex.open(file.path);
  }

  // 📧 Share Invoice via Email or Apps
  Future<void> _shareInvoice() async {
    final output = await getTemporaryDirectory();
    final file = File("${output.path}/invoice.pdf");

    if (await file.exists()) {
      await Share.shareFiles([file.path], text: "Here is your order invoice.");
    } else {
      await Share.share("No invoice found. Please generate PDF first.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderId = DateTime.now().millisecondsSinceEpoch.toString();
    final deliveryDate = DateFormat('dd MMM yyyy').format(DateTime.now().add(const Duration(days: 3)));

    // Save to order history
    final cartController = Get.find<CartController>();
    cartController.addToOrderHistory(
      {
        'orderId': orderId,
        'totalAmount': totalAmount,
        'paymentMethod': paymentMethod,
        'orderedItems': orderedItems,
        'deliveryDate': deliveryDate,
      },
      userDetails,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      appBar: AppBar(
        title: const Text("Order Confirmation"),
        centerTitle: true,
        backgroundColor: const Color(0xFF2a5298),
        elevation: 4,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CustomHomePage(phoneNumber: userDetails['phone'] ?? "email"),
              ),
            );
          },
          icon: const Icon(Icons.arrow_back_ios_new_sharp),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Order ID & Delivery
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF74EBD5), Color(0xFFACB6E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order ID: $orderId",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Estimated Delivery: $deliveryDate",
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ✅ User Details
            _buildInfoCard(
              title: "User Details",
              children: [
                Text("Name: ${userDetails['name'] ?? 'N/A'}"),
                Text("Medicine: ${userDetails['medicine'] ?? 'N/A'}"),
                Text("Blood Group: ${userDetails['bloodGroup'] ?? 'N/A'}"),
                Text("Address: ${userDetails['address'] ?? 'N/A'}"),
                Text("Phone: ${userDetails['phone'] ?? 'N/A'}"),
              ],
            ),
            const SizedBox(height: 16),

            // ✅ Payment Summary
            _buildInfoCard(
              title: "Payment Summary",
              children: [
                Text(
                  "Total Paid: ₹${totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Payment Method: $paymentMethod",
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ✅ Medicine List
            Expanded(
              child: ListView.builder(
                itemCount: orderedItems.length,
                itemBuilder: (context, index) {
                  final item = orderedItems[index];
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.blue.shade100,
                        child: const Icon(
                          Icons.medication,
                          color: Colors.indigo,
                          size: 30,
                        ),
                      ),
                      title: Text(
                        item['name'] ?? "Unknown Medicine",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (item['dose'] != null)
                            Text("Dose: ${item['dose']}"),
                          if (item['stripePrice'] != null)
                            Text("Stripe Price: ₹${item['stripePrice']}"),
                          if (item['boxPrice'] != null)
                            Text("Box Price: ₹${item['boxPrice']}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Buttons Row
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Download PDF"),
                    onPressed: () => _generateAndOpenPDF(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.share),
                    label: const Text("Share"),
                    onPressed: _shareInvoice,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Card Widget
  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}