import 'package:flutter/material.dart';
import '../models/item_model.dart';

class ItemProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(
      id: '1',
      name: 'Kalkulator Saintifik',
      price: 85.00,
      category: 'Gajet',
      createdAt: DateTime.now(),
      note: 'Untuk kelas Matematik & Kriptografi',
    ),
    Item(
      id: '2',
      name: 'Buku Nota Flutter',
      price: 25.50,
      category: 'Buku',
      createdAt: DateTime.now(),
    ),
    Item(
      id: '3',
      name: 'Headphone Wireless',
      price: 159.00,
      category: 'Gajet',
      createdAt: DateTime.now(),
      note: 'Digunakan semasa belajar di perpustakaan',
    ),
  ];

  List<Item> get items => List.unmodifiable(_items);

  // Cari item terkini mengikut ID (supaya DetailScreen sentiasa sync)
  Item? findById(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    return index != -1 ? _items[index] : null;
  }

  // Tapis ikut kategori menggunakan .where() (Chapter 2)
  List<Item> getByCategory(String category) {
    if (category == 'Semua') return items;
    return _items.where((item) => item.category == category).toList();
  }

  // Kira jumlah keseluruhan nilai inventori
  double get totalValue {
    double total = 0;
    for (var item in _items) {
      total += item.price;
    }
    return total;
  }

  // CRUD: Tambah Item
  void addItem(Item newItem) {
    _items.add(newItem);
    notifyListeners();
  }

  // ✅ JAWAPAN LATIHAN FASA 2: Kemas kini harga sahaja mengikut ID
  void updateItemPrice(String id, double newPrice) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      final old = _items[index];
      _items[index] = Item(
        id: old.id,
        name: old.name,
        price: newPrice,
        category: old.category,
        createdAt: old.createdAt,
        note: old.note,
      );
      notifyListeners();
    }
  }

  // ✅ JAWAPAN TUGASAN 2 (CRUD Update): Kemas kini keseluruhan maklumat item
  void updateItem(Item updatedItem) {
    final index = _items.indexWhere((item) => item.id == updatedItem.id);
    if (index != -1) {
      _items[index] = updatedItem;
      notifyListeners();
    }
  }

  // CRUD: Padam Item
  void deleteItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}