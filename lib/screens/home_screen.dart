import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item_model.dart';
import '../providers/item_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/item_card.dart';
import 'add_item_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // ✅ JAWAPAN TUGASAN 1: Local state untuk Live Search
  String _searchQuery = '';

  Future<void> _openAddScreen() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );

    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.green),
      );
    }
  }

  Future<void> _openDetailScreen(Item item) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(item: item)),
    );

    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result), backgroundColor: Colors.redAccent),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('CampusKit')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Pelajar CSM3114'),
              accountEmail: Text('student@umt.edu.my'),
              currentAccountPicture: CircleAvatar(child: Icon(Icons.person)),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Senarai Item'),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.grid_view),
              title: const Text('Galeri Grid'),
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_circle_outline),
              title: const Text('Tambah Item'),
              onTap: () {
                Navigator.pop(context);
                _openAddScreen();
              },
            ),
            const Divider(),
            // ✅ JAWAPAN TUGASAN 3: Suis Mod Gelap Global
            SwitchListTile(
              secondary: Icon(
                themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              title: const Text('Mod Gelap'),
              value: themeProvider.isDarkMode,
              onChanged: (value) {
                context.read<ThemeProvider>().toggleTheme(value);
              },
            ),
          ],
        ),
      ),
      body: Consumer<ItemProvider>(
        builder: (context, provider, child) {
          if (_selectedIndex == 0) {
            return _buildSearchableListView(provider.items);
          } else if (_selectedIndex == 1) {
            return _buildGridView(provider.items);
          } else {
            return _buildCategoryTabs(provider);
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Senarai'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Grid'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Kategori'),
        ],
      ),
    );
  }

  // ✅ JAWAPAN TUGASAN 1: Live Search + ListView.builder
  Widget _buildSearchableListView(List<Item> allItems) {
    final filteredItems = allItems
        .where((item) => item.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari nama item...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              isDense: true,
            ),
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
        ),
        Expanded(
          child: filteredItems.isEmpty
              ? const Center(child: Text('Tiada item ditemui.'))
              : ListView.builder(
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              final item = filteredItems[index];
              return ItemCard(item: item, onTap: () => _openDetailScreen(item));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSimpleListView(List<Item> items) {
    if (items.isEmpty) {
      return const Center(child: Text('Tiada item dalam kategori ini.'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ItemCard(item: item, onTap: () => _openDetailScreen(item));
      },
    );
  }

  Widget _buildGridView(List<Item> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.9,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: InkWell(
            onTap: () => _openDetailScreen(item),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_bag, size: 40, color: Colors.teal),
                  const SizedBox(height: 10),
                  Text(
                    item.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text('RM ${item.price.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryTabs(ItemProvider provider) {
    const categories = ['Semua', 'Gajet', 'Buku', 'Lain-lain'];
    return DefaultTabController(
      length: categories.length,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.teal.withValues(alpha: 0.1),
            width: double.infinity,
            child: Text(
              'Jumlah Nilai Inventori: RM ${provider.totalValue.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Semua'),
              Tab(text: 'Gajet'),
              Tab(text: 'Buku'),
              Tab(text: 'Lain-lain'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: categories
                  .map((cat) => _buildSimpleListView(provider.getByCategory(cat)))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}