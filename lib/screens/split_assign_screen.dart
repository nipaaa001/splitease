import 'package:flutter/material.dart';
import 'list_data_screen.dart';
import '../temp_data.dart';

class SplitAssignScreen extends StatefulWidget {
  const SplitAssignScreen({super.key});

  @override
  State<SplitAssignScreen> createState() => _SplitAssignScreenState();
}

class _SplitAssignScreenState extends State<SplitAssignScreen> {
  @override
  Widget build(BuildContext context) {
    int sharedCount = TempData.items
        .where((item) => (item['assignedTo'] as List).length > 1)
        .length;
    int personalCount = TempData.items
        .where((item) => (item['assignedTo'] as List).length == 1)
        .length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Assign items",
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
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Step 4 of 4 • Split',
                  style: TextStyle(color: Colors.black54),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Details', style: TextStyle(color: Colors.black54)),
                    Text('People', style: TextStyle(color: Colors.black54)),
                    Text('Items', style: TextStyle(color: Colors.black54)),
                    Text(
                      'Split',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Divider(),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(Icons.person_outline, color: Colors.teal.shade700),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Harga item akan dibagi rata di antara peserta yang dipilih. Pilih peserta yang mengonsumsi item ini.',
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              '$sharedCount shared • $personalCount personal',
              style: const TextStyle(color: Colors.black54),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TempData.items.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada item untuk dibagikan',
                      style: TextStyle(color: Colors.black45, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: TempData.items.length,
                    itemBuilder: (context, index) {
                      var item = TempData.items[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        color: const Color(0xFFF4F9F8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    'Rp ${(item['price'] as num).toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.teal,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8.0,
                                children: TempData.people.map((person) {
                                  bool isSelected =
                                      (item['assignedTo'] as List<String>)
                                          .contains(person);
                                  return FilterChip(
                                    label: Text(person),
                                    selected: isSelected,
                                    selectedColor: const Color(0xFF1E7A72),
                                    // PERBAIKAN: Menggunakan labelStyle, bukan textColor
                                    labelStyle: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                    checkmarkColor: Colors.white,
                                    onSelected: (bool selected) {
                                      setState(() {
                                        if (selected) {
                                          (item['assignedTo'] as List<String>)
                                              .add(person);
                                        } else {
                                          (item['assignedTo'] as List<String>)
                                              .remove(person);
                                        }
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: const Color(0xFF287971),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ListDataScreen()),
            );
          },
          child: const Text(
            'See who owes what',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
