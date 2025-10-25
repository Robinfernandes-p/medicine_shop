import 'package:flutter/material.dart';

class MedicineDetailPage extends StatelessWidget {
  final String name;
  final String imageUrl;

  const MedicineDetailPage({
    Key? key,
    required this.name,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name), backgroundColor: Colors.blue.shade600),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  imageUrl,
                  height: 200,
                  width: 200,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) => const Icon(
                        Icons.broken_image,
                        size: 100,
                        color: Colors.grey,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Medicine description or usage info will appear here.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            // --- Buttons Section ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.shopping_cart,
                  label: "Add To Cart",
                  color: Colors.orange,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Buy Now clicked')),
                    );
                  },
                ),
                _buildActionButton(
                  icon: Icons.favorite_border,
                  label: "Wishlist",
                  color: Colors.pink,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to wishlist')),
                    );
                  },
                ),
                _buildActionButton(
                  icon: Icons.share,
                  label: "Share",
                  color: Colors.blue,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share clicked')),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),

            // --- Colorful Info Containers ---
            _buildInfoContainer(
              color: Colors.green.shade100,
              title: "Usage",
              content:
                  "Take 1 tablet after meals, twice a day or as prescribed.",
            ),
            const SizedBox(height: 16),
            _buildInfoContainer(
              color: Colors.yellow.shade100,
              title: "Side Effects",
              content: "May cause drowsiness or dizziness in some individuals.",
            ),
            const SizedBox(height: 16),
            _buildInfoContainer(
              color: Colors.red.shade100,
              title: "Warning",
              content: "Do not consume alcohol while taking this medication.",
            ),
          ],
        ),
      ),
    );
  }

  // Reusable button widget
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onPressed,
    );
  }

  // Reusable colorful info container
  Widget _buildInfoContainer({
    required Color color,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
