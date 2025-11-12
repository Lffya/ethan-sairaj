import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Deluxe Suite', 'icon': Icons.king_bed, 'color': const Color(0xFFD32F2F), 'desc': 'Luxury king-size rooms'},
      {'name': 'Twin Sharing', 'icon': Icons.airline_seat_individual_suite, 'color': const Color(0xFFF57C00), 'desc': 'Two beds, comfortable'},
      {'name': 'Single Room', 'icon': Icons.single_bed, 'color': const Color(0xFF1976D2), 'desc': 'Solo occupancy rooms'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Room Types'),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: (cat['color'] as Color).withOpacity(0.2),
                child: Icon(cat['icon'] as IconData, size: 30, color: cat['color'] as Color),
              ),
              title: Text(cat['name'] as String, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              subtitle: Text(cat['desc'] as String),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => AppRoutes.navigateToCatalogue(context, cat['name'] as String),
            ),
          );
        },
      ),
    );
  }
}