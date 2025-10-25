import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'Telyra_Login_Page.dart';

class MedicalSplashScreen extends StatefulWidget {
  const MedicalSplashScreen({super.key});

  @override
  State<MedicalSplashScreen> createState() => _MedicalSplashScreenState();
}

class _MedicalSplashScreenState extends State<MedicalSplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _textController;
  late final AnimationController _bubbleController;

  final List<_Bubble> _bubbles = [];

  @override
  void initState() {
    super.initState();

    // Logo animation
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();

    // Text fade animation
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) _textController.forward();
    });

    // Bubble animation
    _bubbleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Generate random bubbles
    for (int i = 0; i < 30; i++) {
      _bubbles.add(_Bubble());
    }

    // Navigate to Login
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (_, __, ___) => const TelyraLoginPage(),
            transitionsBuilder:
                (_, animation, __, child) =>
                    FadeTransition(opacity: animation, child: child),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _bubbleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFF5F9FF), Color(0xFFE3EEFF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Floating bubbles
          AnimatedBuilder(
            animation: _bubbleController,
            builder: (_, __) {
              return CustomPaint(
                painter: _BubblePainter(_bubbles, _bubbleController.value),
                child: Container(),
              );
            },
          ),

          // Center content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo with glow
                ScaleTransition(
                  scale: CurvedAnimation(
                    parent: _logoController,
                    curve: Curves.elasticOut,
                  ),
                  child: FadeTransition(
                    opacity: _logoController,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.3),
                            blurRadius: 28,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        "assets/images/medical_logo.png",
                        width: size.width * 0.25,
                        errorBuilder:
                            (context, error, stackTrace) => const Icon(
                              Icons.local_hospital,
                              size: 90,
                              color: Colors.blue,
                            ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Animated Gradient Text
                FadeTransition(
                  opacity: _textController,
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return LinearGradient(
                        colors: [Colors.blue.shade900, Colors.tealAccent],
                      ).createShader(bounds);
                    },
                    child: const Text(
                      "Telyra Health",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                FadeTransition(
                  opacity: _textController,
                  child: const Text(
                    "Your Health, Our Priority",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Rotating Cross Loader
                FadeTransition(
                  opacity: _textController,
                  child: const _LoadingCross(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Rotating Cross Loader
class _LoadingCross extends StatefulWidget {
  const _LoadingCross();

  @override
  State<_LoadingCross> createState() => __LoadingCrossState();
}

class __LoadingCrossState extends State<_LoadingCross>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(shape: BoxShape.rectangle),
        child: CustomPaint(painter: _CrossPainter()),
      ),
    );
  }
}

// Custom Painter for Cross
class _CrossPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = const Color(0xFF1B3C6C)
          ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    final barThickness = w * 0.3;

    canvas.drawRect(
      Rect.fromLTWH(w / 2 - barThickness / 2, 0, barThickness, h),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, h / 2 - barThickness / 2, w, barThickness),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Bubble model
class _Bubble {
  late double x;
  late double y;
  late double radius;
  late double speed;

  _Bubble() {
    final rand = Random();
    x = rand.nextDouble();
    y = rand.nextDouble();
    radius = 4 + rand.nextDouble() * 12;
    speed = 0.2 + rand.nextDouble() * 0.5;
  }
}

// Bubble Painter
class _BubblePainter extends CustomPainter {
  final List<_Bubble> bubbles;
  final double progress;

  _BubblePainter(this.bubbles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.blue.withOpacity(0.15);

    for (var bubble in bubbles) {
      final y = (bubble.y + progress * bubble.speed) % 1.0;
      canvas.drawCircle(
        Offset(bubble.x * size.width, y * size.height),
        bubble.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
