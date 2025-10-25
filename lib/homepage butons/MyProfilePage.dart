/*
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyProfilePage extends StatefulWidget {
  final String phoneNumber;
  const MyProfilePage({super.key, required this.phoneNumber});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  // User Data (starts empty)
  String? name;
  String? email;
  String? address;
  String? bio;
  File? _profileImage;

  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  bool isEditing = true; // First time: editing mode

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 75,
      maxWidth: 600,
    );
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: Colors.teal),
                  title: const Text("Take a Photo"),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo, color: Colors.teal),
                  title: const Text("Choose from Gallery"),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // ✅ professional bg
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
        backgroundColor: Colors.teal.shade700, // ✅ modern color
        actions: [
          if (!isEditing)
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.white),
              onPressed: () => setState(() => isEditing = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: isEditing ? _buildEditForm() : _buildProfileCard(),
      ),
    );
  }

  // ================= FORM =================
  Widget _buildEditForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Center(
            child: GestureDetector(
              onTap: _showImagePickerOptions,
              child: CircleAvatar(
                radius: 65,
                backgroundColor: Colors.teal.shade100,
                backgroundImage:
                    _profileImage != null ? FileImage(_profileImage!) : null,
                child:
                    _profileImage == null
                        ? Icon(
                          Icons.person,
                          size: 70,
                          color: Colors.teal.shade800,
                        )
                        : null,
              ),
            ),
          ),
          const SizedBox(height: 20),

          _buildTextField("Name", (val) => name = val, name),

          // ✅ Email field with @gmail.com validation
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: TextFormField(
              initialValue: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your Email";
                } else if (!value.endsWith("@gmail.com")) {
                  return "Email must end with @gmail.com";
                }
                return null;
              },
              onSaved: (value) => email = value!,
            ),
          ),

          // ✅ Address field required
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: TextFormField(
              initialValue: address,
              decoration: const InputDecoration(
                labelText: "Address",
                border: OutlineInputBorder(),
              ),
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? "Please enter your Address"
                          : null,
              onSaved: (value) => address = value!,
            ),
          ),

          _buildTextField("Bio", (val) => bio = val, bio, maxLines: 3),

          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal.shade700,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                setState(() => isEditing = false);
              }
            },
            child: const Text(
              "Save Profile",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    Function(String) onSaved,
    String? initialValue, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        initialValue: initialValue,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.teal.shade700, width: 2),
          ),
        ),
        validator:
            (value) =>
                value == null || value.isEmpty
                    ? "Please enter your $label"
                    : null,
        onSaved: (value) => onSaved(value!),
      ),
    );
  }

  // ================= CARD =================
  Widget _buildProfileCard() {
    return Card(
      color: Colors.white, // ✅ clean background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage:
                  _profileImage != null ? FileImage(_profileImage!) : null,
              child:
                  _profileImage == null
                      ? Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.teal.shade700,
                      )
                      : null,
            ),
            const SizedBox(height: 20),
            _buildProfileRow(Icons.person, "Name", name ?? "-"),
            _buildProfileRow(Icons.email, "Email", email ?? "-"),
            _buildProfileRow(Icons.phone, "Phone", widget.phoneNumber),
            _buildProfileRow(Icons.home, "Address", address ?? "-"),
            _buildProfileRow(Icons.info, "Bio", bio ?? "-"),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromARGB(255, 113, 145, 238), size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'dart:math';

import '../data/database.dart';

class MyProfilePage extends StatefulWidget {
  final String phoneNumber;
  const MyProfilePage({super.key, required this.phoneNumber});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage> {
  // User Data
  String? name;
  String? email;
  String? address;
  String? bio;
  File? _profileImage;
  String? _profileImagePath;

  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  bool isEditing = true;
  bool isLoading = false;

  // Firebase and SQLite instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  // Load profile data from Firestore and SQLite
  Future<void> _loadProfileData() async {
    User? user = _auth.currentUser;
    if (user != null) {
      try {
        // Load from Firestore
        DocumentSnapshot doc = await _firestore.collection('users').doc(user.uid).get();
        if (doc.exists) {
          setState(() {
            name = doc['name'];
            email = doc['email'];
            address = doc['address'];
            bio = doc['bio'];
            isEditing = false; // Start in view mode if data exists
          });
        }

        // Load image path from SQLite
        String? imagePath = await _dbHelper.getProfileImagePath(user.uid);
        if (imagePath != null && File(imagePath).existsSync()) {
          setState(() {
            _profileImagePath = imagePath;
            _profileImage = File(imagePath);
          });
        }
      } catch (e) {
        _showSnackBar('Error loading profile: $e', color: Colors.red);
      }
    }
  }

  // Save profile data to Firestore and SQLite
  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() => isLoading = true);

      try {
        User? user = _auth.currentUser;
        if (user != null) {
          String? imagePath = _profileImagePath;
          if (_profileImage != null) {
            // Save image to local storage
            final directory = await getApplicationDocumentsDirectory();
            imagePath = path.join(directory.path, '${user.uid}_profile.jpg');
            await _profileImage!.copy(imagePath);
            // Save image path to SQLite
            await _dbHelper.saveProfileImage(user.uid, imagePath);
          }

          // Save to Firestore
          await _firestore.collection('users').doc(user.uid).set({
            'name': name,
            'email': email,
            'phoneNumber': widget.phoneNumber,
            'address': address,
            'bio': bio,
            'updatedAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));

          setState(() {
            isLoading = false;
            isEditing = false;
            _profileImagePath = imagePath;
          });
          _showSnackBar('Profile saved successfully!', color: Colors.green);
        } else {
          setState(() => isLoading = false);
          _showSnackBar('User not logged in', color: Colors.red);
        }
      } catch (e) {
        setState(() => isLoading = false);
        _showSnackBar('Error saving profile: $e', color: Colors.red);
      }
    }
  }

  // Pick image from camera or gallery
  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 75,
      maxWidth: 600,
    );
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  // Show image picker options
  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.blueAccent),
              title: Text('Take a Photo', style: GoogleFonts.poppins()),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo, color: Colors.blueAccent),
              title: Text('Choose from Gallery', style: GoogleFonts.poppins()),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Show snackbar for feedback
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
                        Icons.person,
                        size: 100,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ).animate().scale(duration: 800.ms, curve: Curves.elasticOut).fadeIn(),
                  const SizedBox(height: 15),
                  Text(
                    "My Profile",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                    textAlign: TextAlign.center,
                  ).animate().fade(duration: 700.ms).slideY(begin: 0.5),
                  const SizedBox(height: 25),
                  GlassCard(
                    child: isEditing ? _buildEditForm() : _buildProfileCard(),
                  ).animate().fade(duration: 800.ms).slideY(begin: 0.5),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: !isEditing
          ? FloatingActionButton(
        onPressed: () => setState(() => isEditing = true),
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.edit, color: Colors.white),
      ).animate().fade(duration: 600.ms).scale()
          : null,
    );
  }

  // Edit Form
  Widget _buildEditForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Center(
            child: GestureDetector(
              onTap: _showImagePickerOptions,
              child: CircleAvatar(
                radius: 65,
                backgroundColor: Colors.blueAccent.withOpacity(0.1),
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!)
                    : _profileImagePath != null && File(_profileImagePath!).existsSync()
                    ? FileImage(File(_profileImagePath!))
                    : null,
                child: _profileImage == null && _profileImagePath == null
                    ? Icon(
                  Icons.person,
                  size: 70,
                  color: Colors.blueAccent,
                )
                    : null,
              ),
            ).animate().fade(duration: 700.ms).scale(),
          ),
          const SizedBox(height: 20),
          _buildTextField("Name", (val) => name = val, name),
          _buildTextField(
            "Email",
                (val) => email = val,
            email,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter your Email";
              } else if (!value.endsWith("@gmail.com")) {
                return "Email must end with @gmail.com";
              }
              return null;
            },
          ),
          _buildTextField("Address", (val) => address = val, address),
          _buildTextField("Bio", (val) => bio = val, bio, maxLines: 3),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            ),
            onPressed: isLoading ? null : _saveProfile,
            child: isLoading
                ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : Text(
              "Save Profile",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ).animate().fade(duration: 600.ms).scale(),
        ],
      ),
    );
  }

  Widget _buildTextField(
      String label,
      Function(String) onSaved,
      String? initialValue, {
        int maxLines = 1,
        String? Function(String?)? validator,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        initialValue: initialValue,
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
        style: GoogleFonts.poppins(),
        validator: validator ?? (value) => value == null || value.isEmpty ? "Please enter your $label" : null,
        onSaved: (value) => onSaved(value!),
      ),
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  // Profile Card
  Widget _buildProfileCard() {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          backgroundImage: _profileImage != null
              ? FileImage(_profileImage!)
              : _profileImagePath != null && File(_profileImagePath!).existsSync()
              ? FileImage(File(_profileImagePath!))
              : null,
          child: _profileImage == null && _profileImagePath == null
              ? Icon(
            Icons.person,
            size: 60,
            color: Colors.blueAccent,
          )
              : null,
        ).animate().fade(duration: 700.ms).scale(),
        const SizedBox(height: 20),
        _buildProfileRow(Icons.person, "Name", name ?? "-"),
        _buildProfileRow(Icons.email, "Email", email ?? "-"),
        _buildProfileRow(Icons.phone, "Phone", widget.phoneNumber),
        _buildProfileRow(Icons.home, "Address", address ?? "-"),
        _buildProfileRow(Icons.info, "Bio", bio ?? "-"),
      ],
    ).animate().fade(duration: 700.ms).slideY(begin: 0.5);
  }

  Widget _buildProfileRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade600),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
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
  bool shouldRepaint(covariant _FloatingParticles oldDelegate) {
    return true; // Always repaint for dynamic particle effect
  }
}