import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class AnimatedNotification extends StatelessWidget {
  final String message;
  final IconData icon;
  final Color color;

  const AnimatedNotification({
    Key? key,
    required this.message,
    this.icon = Icons.notifications_active,
    this.color = Colors.deepPurpleAccent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SlideInDown(
      duration: const Duration(milliseconds: 500),
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.95),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Show notification overlay
void showAnimatedNotification(
  BuildContext context, {
  required String message,
  IconData icon = Icons.notifications_active,
  Color color = Colors.deepPurpleAccent,
}) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder:
        (_) => Positioned(
          top: 50,
          left: 0,
          right: 0,
          child: AnimatedNotification(
            message: message,
            icon: icon,
            color: color,
          ),
        ),
  );

  overlay.insert(overlayEntry);

  Future.delayed(const Duration(seconds: 3), () {
    overlayEntry.remove();
  });
}
