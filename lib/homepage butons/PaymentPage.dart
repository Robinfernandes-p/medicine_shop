import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:presai/homepage%20butons/CartController.dart';
import 'package:presai/homepage%20butons/confirmation_page.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

// Enum for payment methods
enum PaymentMethod { upi, card, cash }

class PaymentPage extends StatefulWidget {
  final double totalAmount;
  final List<Map<String, dynamic>> orderedItems;

  const PaymentPage({
    Key? key,
    required this.totalAmount,
    required this.orderedItems,
  }) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage>
    with SingleTickerProviderStateMixin {
  PaymentMethod? selectedMethod = PaymentMethod.upi;
  bool isPaid = false;
  bool isProcessing = false;
  bool isListening = false;
  String lastWords = "";
  bool awaitingConfirmation = false;

  final FlutterTts flutterTts = FlutterTts();
  late stt.SpeechToText speech;

  // Form key and controllers for user input
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _medicineController = TextEditingController();
  final TextEditingController _bloodGroupController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    speech = stt.SpeechToText();
  }

  @override
  void dispose() {
    flutterTts.stop();
    _nameController.dispose();
    _medicineController.dispose();
    _bloodGroupController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // 🎙️ Start Listening
  Future<void> _startListening() async {
    bool available = await speech.initialize(
      onStatus: (status) => debugPrint("Speech status: $status"),
      onError: (error) => debugPrint("Speech error: $error"),
    );

    if (available) {
      setState(() => isListening = true);
      speech.listen(
        onResult: (result) {
          final recognized = result.recognizedWords.toLowerCase();
          setState(() => lastWords = recognized);
          _processVoiceCommand(recognized);
        },
      );
    }
  }

  // 🛑 Stop Listening
  void _stopListening() {
    setState(() => isListening = false);
    speech.stop();
  }

  // 🧠 Voice Commands
  void _processVoiceCommand(String command) {
    if (command.contains("upi") || command.contains("wallet")) {
      _updateMethod(PaymentMethod.upi, "You selected UPI Wallet");
    } else if (command.contains("card") ||
        command.contains("credit") ||
        command.contains("debit")) {
      _updateMethod(PaymentMethod.card, "You selected Credit or Debit Card");
    } else if (command.contains("cash") || command.contains("delivery")) {
      _updateMethod(PaymentMethod.cash, "You selected Cash on Delivery");
    } else if (command.contains("pay")) {
      _speak("Do you want to confirm the payment?");
      awaitingConfirmation = true;
    } else if (awaitingConfirmation &&
        (command.contains("yes") || command.contains("confirm"))) {
      _showSuccess();
      awaitingConfirmation = false;
    } else if (awaitingConfirmation && command.contains("no")) {
      _speak("Payment cancelled");
      awaitingConfirmation = false;
    }
  }

  void _updateMethod(PaymentMethod method, String speechText) {
    setState(() => selectedMethod = method);
    _speak(speechText);
  }

  // 🔊 Voice feedback
  Future<void> _speak(String text) async {
    _stopListening();
    await flutterTts.setLanguage("en-IN");
    await flutterTts.setSpeechRate(0.9);
    await flutterTts.setPitch(1.0);
    await flutterTts.setVolume(1.0);
    await flutterTts.speak(text);
  }

  // ✅ Success & Navigate
  void _showSuccess() async {
    if (isProcessing) return;

    // Validate form
    if (!_formKey.currentState!.validate()) {
      Get.snackbar("Error", "Please fill all required fields");
      return;
    }

    if (selectedMethod == null) {
      Get.snackbar("Error", "Please select a payment method first");
      return;
    }

    setState(() => isProcessing = true);

    // 🎯 Cash on Delivery → Confirmation Page (no popup)
    if (selectedMethod == PaymentMethod.cash) {
      _speak("Your order has been placed successfully with Cash on Delivery");
      Get.offAll(
            () => ConfirmationPage(
          totalAmount: widget.totalAmount,
          paymentMethod: _methodToText(selectedMethod!),
          orderedItems: widget.orderedItems,
          userDetails: {
            'name': _nameController.text,
            'medicine': _medicineController.text,
            'bloodGroup': _bloodGroupController.text,
            'address': _addressController.text,
            'phone': _phoneController.text,
          },
        ),
      );
      setState(() {
        isProcessing = false;
        isPaid = true;
      });
      return;
    }

    // 💳 UPI / Card → Show Success dialog then go Confirmation Page
    _speak(
      "Your payment of rupees ${widget.totalAmount.toStringAsFixed(2)} using ${_methodToText(selectedMethod!)} was successful",
    );

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Lottie.network(
                  "https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json",
                  width: 150,
                  height: 150,
                  repeat: false,
                ),
                const SizedBox(height: 12),
                const Text(
                  "Payment Successful!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "₹${widget.totalAmount.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text("Paid via ${_methodToText(selectedMethod!)}"),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final cartController = Get.find<CartController>();
                    Get.offAll(
                          () => ConfirmationPage(
                        totalAmount: widget.totalAmount,
                        paymentMethod: _methodToText(selectedMethod!),
                        orderedItems: widget.orderedItems,
                        userDetails: {
                          'name': _nameController.text,
                          'medicine': _medicineController.text,
                          'bloodGroup': _bloodGroupController.text,
                          'address': _addressController.text,
                          'phone': _phoneController.text,
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Done", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    setState(() {
      isPaid = true;
      isProcessing = false;
    });
  }

  // 🔹 Payment Option UI
  Widget _buildPaymentOption(
      IconData icon,
      PaymentMethod method,
      String title,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.indigo.withOpacity(0.1),
          child: Icon(icon, color: Colors.indigo),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: Radio<PaymentMethod>(
          value: method,
          groupValue: selectedMethod,
          activeColor: Colors.indigo,
          onChanged: (value) => setState(() => selectedMethod = value),
        ),
        onTap: () => setState(() => selectedMethod = method),
      ),
    );
  }

  String _methodToText(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.upi:
        return "UPI / Wallet";
      case PaymentMethod.card:
        return "Credit / Debit Card";
      case PaymentMethod.cash:
        return "Cash on Delivery";
    }
  }

  // Form field builder
  Widget _buildTextField(TextEditingController controller, String label, {bool isPhone = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[100],
        ),
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }
          if (isPhone && value.length != 10) {
            return 'Phone number must be 10 digits';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      appBar: AppBar(
        title: const Text(
          "Payment",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF2a5298),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              isListening ? Icons.mic : Icons.mic_none,
              color: Colors.white,
            ),
            onPressed: isListening ? _stopListening : _startListening,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              margin: const EdgeInsets.all(16),
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF74EBD5), Color(0xFFACB6E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Amount:",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "₹${widget.totalAmount.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!isPaid) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Enter Your Details",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              _buildTextField(_nameController, "Name"),
              _buildTextField(_medicineController, "Medicine"),
              _buildTextField(_bloodGroupController, "Blood Group"),
              _buildTextField(_addressController, "Address"),
              _buildTextField(_phoneController, "Phone Number", isPhone: true),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Select Payment Method",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    _buildPaymentOption(
                      Icons.account_balance_wallet,
                      PaymentMethod.upi,
                      "UPI / Wallet",
                    ),
                    _buildPaymentOption(
                      Icons.credit_card,
                      PaymentMethod.card,
                      "Credit / Debit Card",
                    ),
                    _buildPaymentOption(
                      Icons.currency_rupee,
                      PaymentMethod.cash,
                      "Cash on Delivery",
                    ),
                  ],
                ),
              ),
            ] else
              const Spacer(),
            if (!isPaid)
              Container(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    isProcessing ? Colors.grey : Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 6,
                  ),
                  onPressed: isProcessing ? null : _showSuccess,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock, color: Colors.white, size: 22),
                      const SizedBox(width: 8),
                      Text(
                        isProcessing
                            ? "Processing..."
                            : "Pay ₹${widget.totalAmount.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}