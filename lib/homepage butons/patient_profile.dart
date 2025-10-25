/*
import 'package:flutter/material.dart';

// PatientsPage showing simple list of patients with button to add new patient (open form)
class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  final List<Map<String, String>> patients = const [
    {'name': 'John Doe', 'age': '30', 'gender': 'Male'},
    {'name': 'Jane Smith', 'age': '25', 'gender': 'Female'},
    {'name': 'Alex Johnson', 'age': '40', 'gender': 'Other'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patients List')),
      body: ListView.builder(
        itemCount: patients.length,
        itemBuilder: (context, index) {
          final patient = patients[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Text(
                  patient['name']![0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(patient['name']!),
              subtitle: Text(
                'Age: ${patient['age']} • Gender: ${patient['gender']}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tapped on ${patient['name']}')),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add New Patient',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PatientFormPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// PatientFormPage with the form you requested
class PatientFormPage extends StatefulWidget {
  const PatientFormPage({super.key});

  @override
  State<PatientFormPage> createState() => _PatientFormPageState();
}

class _PatientFormPageState extends State<PatientFormPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController medicationController = TextEditingController();
  final TextEditingController sideEffectsController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();

  String? selectedGender;
  String? selectedSeverity;
  DateTime? medicationDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: medicationDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != medicationDate) {
      setState(() {
        medicationDate = picked;
      });
    }
  }

  void _submitForm() {
    if (fullNameController.text.isEmpty ||
        ageController.text.isEmpty ||
        selectedGender == null ||
        medicationController.text.isEmpty ||
        sideEffectsController.text.isEmpty ||
        selectedSeverity == null ||
        medicationDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields.')),
      );
      return;
    }

    // For now just show a success snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form submitted successfully!')),
    );

    // Clear fields after submission
    fullNameController.clear();
    ageController.clear();
    medicationController.clear();
    sideEffectsController.clear();
    commentsController.clear();
    setState(() {
      selectedGender = null;
      selectedSeverity = null;
      medicationDate = null;
    });
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required void Function(T?) onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: onChanged,
      items:
          items.map((item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(item.toString()),
            );
          }).toList(),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      keyboardType: label == 'Age' ? TextInputType.number : TextInputType.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Patient Medication Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextField(label: 'Full Name', controller: fullNameController),
            const SizedBox(height: 12),
            _buildTextField(label: 'Age', controller: ageController),
            const SizedBox(height: 12),
            _buildDropdown<String>(
              label: 'Gender',
              value: selectedGender,
              items: const ['Male', 'Female', 'Other'],
              onChanged: (val) => setState(() => selectedGender = val),
            ),
            const SizedBox(height: 12),
            _buildTextField(
              label: 'Medication Taken',
              controller: medicationController,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              label: 'Side Effects Experienced',
              controller: sideEffectsController,
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            _buildDropdown<String>(
              label: 'Severity',
              value: selectedSeverity,
              items: const ['Mild', 'Moderate', 'Severe'],
              onChanged: (val) => setState(() => selectedSeverity = val),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () => _selectDate(context),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Date of Medication',
                  border: OutlineInputBorder(),
                ),
                child: Text(
                  medicationDate == null
                      ? 'Select Date'
                      : '${medicationDate!.day}/${medicationDate!.month}/${medicationDate!.year}',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildTextField(
              label: 'Other Comments (Optional)',
              controller: commentsController,
              maxLines: 2,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submitForm, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }
}
*/
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math';

class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: Stack(
        children: [
          // Background particle effect
          Positioned.fill(child: CustomPaint(painter: _FloatingParticles())),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    "Patients List",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fade(duration: 700.ms).slideY(begin: 0.5),
                ),
                // Firestore StreamBuilder
                Expanded(
                  child: user == null
                      ? Center(
                    child: Text(
                      "Please log in to view patients",
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                  )
                      : StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('users')
                        .doc(user.uid)
                        .collection('patients')
                        .orderBy('createdAt', descending: true)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Error: ${snapshot.error}",
                            style: GoogleFonts.poppins(fontSize: 16),
                          ),
                        );
                      }
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final patients = snapshot.data!.docs;
                      if (patients.isEmpty) {
                        return Center(
                          child: Text(
                            "No patients added yet",
                            style: GoogleFonts.poppins(fontSize: 16),
                          ),
                        );
                      }
                      return ListView.builder(
                        itemCount: patients.length,
                        itemBuilder: (context, index) {
                          final patient = patients[index].data() as Map<String, dynamic>;
                          return GlassCard(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Text(
                                  patient['fullName'][0],
                                  style: GoogleFonts.poppins(color: Colors.white),
                                ),
                              ),
                              title: Text(
                                patient['fullName'],
                                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text(
                                'Age: ${patient['age']} • Gender: ${patient['gender']}\nMedication: ${patient['medication']}',
                                style: GoogleFonts.poppins(),
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.arrow_forward_ios, color: Colors.blueAccent),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Tapped on ${patient['fullName']}'),
                                      backgroundColor: Colors.blueAccent,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ).animate().fade(duration: 600.ms).slideX(begin: 0.2);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add New Patient',
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PatientFormPage()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ).animate().fade(duration: 600.ms).scale(),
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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
class PatientFormPage extends StatefulWidget {
  const PatientFormPage({super.key});

  @override
  State<PatientFormPage> createState() => _PatientFormPageState();
}

class _PatientFormPageState extends State<PatientFormPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController medicationController = TextEditingController();
  final TextEditingController sideEffectsController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();
  String? selectedGender;
  String? selectedSeverity;
  DateTime? medicationDate;
  bool isSubmitting = false;

  // Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: medicationDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != medicationDate) {
      setState(() {
        medicationDate = picked;
      });
    }
  }

  Future<void> _submitForm() async {
    if (fullNameController.text.isEmpty ||
        ageController.text.isEmpty ||
        selectedGender == null ||
        medicationController.text.isEmpty ||
        sideEffectsController.text.isEmpty ||
        selectedSeverity == null ||
        medicationDate == null) {
      _showSnackBar('Please fill all required fields.', color: Colors.red);
      return;
    }

    setState(() => isSubmitting = true);

    try {
      User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).collection('patients').add({
          'fullName': fullNameController.text.trim(),
          'age': int.tryParse(ageController.text.trim()) ?? 0,
          'gender': selectedGender,
          'medication': medicationController.text.trim(),
          'sideEffects': sideEffectsController.text.trim(),
          'severity': selectedSeverity,
          'medicationDate': medicationDate,
          'comments': commentsController.text.trim(),
          'createdAt': FieldValue.serverTimestamp(),
        });

        setState(() => isSubmitting = false);
        _showSnackBar('Form submitted successfully!', color: Colors.green);

        // Clear fields after submission
        fullNameController.clear();
        ageController.clear();
        medicationController.clear();
        sideEffectsController.clear();
        commentsController.clear();
        setState(() {
          selectedGender = null;
          selectedSeverity = null;
          medicationDate = null;
        });
      } else {
        setState(() => isSubmitting = false);
        _showSnackBar('User not logged in', color: Colors.red);
      }
    } catch (e) {
      setState(() => isSubmitting = false);
      _showSnackBar('Error submitting form: $e', color: Colors.red);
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

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
      ),
      keyboardType: label == 'Age' ? TextInputType.number : TextInputType.text,
      style: GoogleFonts.poppins(),
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required void Function(T?) onChanged,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: onChanged,
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(item.toString(), style: GoogleFonts.poppins()),
        );
      }).toList(),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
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
              child: Column(
                children: [
                  // Lottie animation header
                  SizedBox(
                    height: 160,
                    child: Lottie.asset(
                      "assets/animations/doctor_logo.json",
                      repeat: true,
                      errorBuilder: (context, error, stack) => const Icon(
                        Icons.medical_services,
                        size: 100,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ).animate().scale(duration: 800.ms, curve: Curves.elasticOut).fadeIn(),
                  const SizedBox(height: 15),
                  Text(
                    "Patient Medication Form",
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
                      children: [
                        _buildTextField(label: 'Full Name *', controller: fullNameController),
                        const SizedBox(height: 12),
                        _buildTextField(label: 'Age *', controller: ageController),
                        const SizedBox(height: 12),
                        _buildDropdown<String>(
                          label: 'Gender *',
                          value: selectedGender,
                          items: const ['Male', 'Female', 'Other'],
                          onChanged: (val) => setState(() => selectedGender = val),
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          label: 'Medication Taken *',
                          controller: medicationController,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          label: 'Side Effects Experienced *',
                          controller: sideEffectsController,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 12),
                        _buildDropdown<String>(
                          label: 'Severity *',
                          value: selectedSeverity,
                          items: const ['Mild', 'Moderate', 'Severe'],
                          onChanged: (val) => setState(() => selectedSeverity = val),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => _selectDate(context),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: 'Date of Medication *',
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
                              medicationDate == null
                                  ? 'Select Date'
                                  : '${medicationDate!.day}/${medicationDate!.month}/${medicationDate!.year}',
                              style: GoogleFonts.poppins(fontSize: 16),
                            ),
                          ),
                        ).animate().fade(duration: 700.ms).slideY(begin: 0.5),
                        const SizedBox(height: 12),
                        _buildTextField(
                          label: 'Other Comments (Optional)',
                          controller: commentsController,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isSubmitting ? null : _submitForm,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 3,
                            ),
                            child: isSubmitting
                                ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                                : Text(
                              'Submit',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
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
        ],
      ),
    );
  }
}

