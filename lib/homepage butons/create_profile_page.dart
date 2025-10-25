/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:presai/homepage%20butons/patient_profile.dart';

class CreateProfilePage extends StatefulWidget {
  const CreateProfilePage({Key? key}) : super(key: key);

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  DateTime? selectedDate;
  String selectedGender = '';
  bool isSaving = false;

  void _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedGender.isNotEmpty) {
      setState(() => isSaving = true);

      Future.delayed(const Duration(seconds: 2), () {
        setState(() => isSaving = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile created successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        Get.to(() => const PatientFormPage());
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all required fields.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      validator:
          (value) =>
              value == null || value.trim().isEmpty
                  ? '$label is required'
                  : null,
      decoration: InputDecoration(
        labelText: '$label *',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  Widget _buildGenderSelector() {
    final List<String> options = ['Male', 'Female', 'Other'];

    return Wrap(
      spacing: 12,
      children:
          options.map((gender) {
            final isSelected = selectedGender == gender;
            return ChoiceChip(
              label: Text(gender),
              selected: isSelected,
              onSelected: (_) => setState(() => selectedGender = gender),
              selectedColor: Colors.deepPurple,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
              backgroundColor: Colors.grey[200],
              elevation: isSelected ? 4 : 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDate(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Date of Birth *',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: Colors.grey[100],
        ),
        child: Text(
          selectedDate != null
              ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
              : 'Tap to select date',
          style: TextStyle(
            color: selectedDate != null ? Colors.black : Colors.grey[600],
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Profile'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 24),

                _buildInputField(
                  label: 'First Name',
                  controller: firstNameController,
                ),
                const SizedBox(height: 20),

                _buildInputField(
                  label: 'Last Name',
                  controller: lastNameController,
                ),
                const SizedBox(height: 20),

                _buildDatePicker(context),
                const SizedBox(height: 24),

                const Text(
                  'Select Gender *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                _buildGenderSelector(),
                if (selectedGender.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Please select a gender',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),

                const SizedBox(height: 36),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isSaving ? null : _saveProfile,
                    icon:
                        isSaving
                            ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                            : const Icon(Icons.check),
                    label: Text(isSaving ? 'Saving...' : 'Save Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(fontSize: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';

import 'package:presai/homepage%20butons/patient_profile.dart';

class CreateProfilePage extends StatefulWidget {
  const CreateProfilePage({super.key});

  @override
  State<CreateProfilePage> createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  DateTime? selectedDate;
  String selectedGender = '';
  bool isSaving = false;

  // Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedGender.isNotEmpty) {
      setState(() => isSaving = true);

      try {
        User? user = _auth.currentUser;
        if (user != null) {
          await _firestore.collection('users').doc(user.uid).set({
            'firstName': firstNameController.text.trim(),
            'lastName': lastNameController.text.trim(),
            'dateOfBirth': selectedDate,
            'gender': selectedGender,
            'createdAt': FieldValue.serverTimestamp(),
          });

          setState(() => isSaving = false);
          _showSnackBar('Profile created successfully!', color: Colors.green);

          Get.to(() => const PatientFormPage());
        } else {
          setState(() => isSaving = false);
          _showSnackBar('User not logged in', color: Colors.red);
        }
      } catch (e) {
        setState(() => isSaving = false);
        _showSnackBar('Error saving profile: $e', color: Colors.red);
      }
    } else {
      _showSnackBar('Please complete all required fields.', color: Colors.red);
    }
  }

  void _showSnackBar(String message, {Color color = Colors.blueAccent}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
  }) {
    return TextFormField(
      controller: controller,
      validator: (value) => value == null || value.trim().isEmpty ? '$label is required' : null,
      decoration: InputDecoration(
        labelText: '$label *',
        labelStyle: GoogleFonts.poppins(),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
      ),
      style: GoogleFonts.poppins(),
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  Widget _buildGenderSelector() {
    final List<String> options = ['Male', 'Female', 'Other'];

    return Wrap(
      spacing: 12,
      children: options.map((gender) {
        final isSelected = selectedGender == gender;
        return ChoiceChip(
          label: Text(gender, style: GoogleFonts.poppins(color: isSelected ? Colors.white : Colors.black)),
          selected: isSelected,
          onSelected: (_) => setState(() => selectedGender = gender),
          selectedColor: Colors.blueAccent,
          backgroundColor: Colors.white.withOpacity(0.2),
          elevation: isSelected ? 4 : 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }).toList(),
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  Widget _buildDatePicker(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDate(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Date of Birth *',
          labelStyle: GoogleFonts.poppins(),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
            borderRadius: BorderRadius.circular(14),
          ),
          filled: true,
          fillColor: Colors.white.withOpacity(0.1),
        ),
        child: Text(
          selectedDate != null
              ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
              : 'Tap to select date',
          style: GoogleFonts.poppins(
            color: selectedDate != null ? Colors.black : Colors.grey[600],
            fontSize: 16,
          ),
        ),
      ),
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background particle effect
          Positioned.fill(child: CustomPaint(painter: _FloatingParticles())),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Lottie animation header
                    SizedBox(
                      height: 160,
                      child: Lottie.asset(
                        "assets/animations/doctor_logo.json",
                        repeat: true,
                        errorBuilder: (context, error, stack) => const Icon(
                          Icons.person,
                          size: 100,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ).animate().scale(duration: 800.ms, curve: Curves.elasticOut).fadeIn(),
                    const SizedBox(height: 15),
                    Text(
                      "Create Your Profile",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                      textAlign: TextAlign.center,
                    ).animate().fade(duration: 700.ms).slideY(begin: 0.5),
                    const SizedBox(height: 25),
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Personal Information',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blueAccent,
                            ),
                          ).animate().fade(duration: 700.ms).slideY(begin: 0.5),
                          const SizedBox(height: 20),
                          _buildInputField(
                            label: 'First Name',
                            controller: firstNameController,
                          ),
                          const SizedBox(height: 20),
                          _buildInputField(
                            label: 'Last Name',
                            controller: lastNameController,
                          ),
                          const SizedBox(height: 20),
                          _buildDatePicker(context),
                          const SizedBox(height: 20),
                          Text(
                            'Select Gender *',
                            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          _buildGenderSelector(),
                          if (selectedGender.isEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                'Please select a gender',
                                style: GoogleFonts.poppins(color: Colors.red),
                              ),
                            ).animate().fade(duration: 700.ms),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: isSaving ? null : _saveProfile,
                              icon: isSaving
                                  ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                                  : const Icon(Icons.check),
                              label: Text(
                                isSaving ? 'Saving...' : 'Save Profile',
                                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 3,
                              ),
                            ).animate().fade(duration: 600.ms).scale(duration: 600.ms),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Glassmorphic Card Widget ---
class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

// --- Floating particles for background ---
class _FloatingParticles extends CustomPainter {
  final Random _rand = Random();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blueAccent.withOpacity(0.08);
    for (int i = 0; i < 80; i++) {
      final x = _rand.nextDouble() * size.width;
      final y = _rand.nextDouble() * size.height;
      final r = 2 + _rand.nextDouble() * 4;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}