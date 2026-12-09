import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/item_model.dart';
import '../providers/item_provider.dart';
import 'add_item_screen.dart';

class DetailScreen extends StatelessWidget {
  final Item item;

  const DetailScreen({super.key, required this.item});

  // ✅ JAWAPAN TUGASAN 2: Buka AddItemScreen dengan data sedia ada
  Future<void> _openEditScreen(BuildContext context, Item currentItem) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => AddItemScreen(existingItem: currentItem),
      ),
    );

    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.blue),
      );
    }
  }

  void _confirmDelete(BuildContext context, Item currentItem) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Padam Item?'),
        content: Text('Anda pasti mahu memadam "${currentItem.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('BATAL'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              context.read<ItemProvider>().deleteItem(currentItem.id);
              Navigator.pop(ctx); // Tutup dialog
              if (Navigator.canPop(context)) {
                Navigator.pop(context, '${currentItem.name} telah dipadam.');
              }
            },
            child: const Text('PADAM', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Pantau perubahan item secara live daripada Provider
    final currentItem = context.watch<ItemProvider>().findById(item.id) ?? item;

    return Scaffold(
      appBar: AppBar(
        title: Text(currentItem.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit Item',
            onPressed: () => _openEditScreen(context, currentItem),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Padam Item',
            onPressed: () => _confirmDelete(context, currentItem),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'RM ${currentItem.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                if (currentItem.isExpensive) ...[
                  const SizedBox(width: 10),
                  const Chip(
                    avatar: Icon(Icons.star, size: 16, color: Colors.amber),
                    label: Text('Item Premium'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Chip(label: Text('Kategori: ${currentItem.category}')),
            const Divider(height: 32),
            Text('Tarikh Rekod: ${DateFormat('dd/MM/yyyy HH:mm').format(currentItem.createdAt)}'),
            const SizedBox(height: 12),
            const Text('Catatan:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(currentItem.displayNote),
          ],
        ),
      ),
    );
  }
}