import 'package:flutter/material.dart';
import 'items_manual_screen.dart'; // Navigasi ke Halaman Items (Manual)

class ItemsPasteScreen extends StatelessWidget {
  const ItemsPasteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add items",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Langkah
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Step 3 of 4 • Items',
                  style: TextStyle(color: Colors.black54),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Details', style: TextStyle(color: Colors.black54)),
                    Text('People', style: TextStyle(color: Colors.black54)),
                    Text('Items', style: TextStyle(color: Colors.black)),
                    Text('Split', style: TextStyle(color: Colors.black54)),
                  ],
                ),
                Divider(),
              ],
            ),
          ),
          // Tab Opsi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FilterChip(
                  label: const Text(
                    'Paste receipt',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  selected: true,
                  onSelected: (b) {},
                  avatar: const Icon(Icons.paste, color: Colors.white),
                  backgroundColor: Colors.teal.shade700,
                  labelStyle: const TextStyle(color: Colors.white),
                ),
                FilterChip(
                  label: const Text('Manual'),
                  selected: false,
                  onSelected: (b) {},
                  avatar: const Icon(Icons.edit_outlined, color: Colors.teal),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Input Teks Besar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              maxLines: 8,
              decoration: InputDecoration(
                hintText: 'Paste your receipt text here, one item per line...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Saran Teks Contoh
          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Try a sample receipt',
                style: TextStyle(color: Colors.teal),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Tombol Deteksi
          Center(
            child: ActionChip(
              avatar: const Icon(
                Icons.auto_awesome_outlined,
                size: 20,
                color: Colors.black,
              ),
              label: const Text('Detect items automatically'),
              onPressed: () {},
            ),
          ),
        ],
      ),
      // Tombol Besar Bawah
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.teal.shade700,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          onPressed: () {
            // Simulasi deteksi dan lanjut ke input manual (dengan data terisi)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ItemsManualScreen(),
              ),
            );
          },
          child: const Text('Assign items', style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
