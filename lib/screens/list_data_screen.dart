import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../temp_data.dart';

class ListDataScreen extends StatefulWidget {
  const ListDataScreen({super.key});

  @override
  State<ListDataScreen> createState() => _ListDataScreenState();
}

class _ListDataScreenState extends State<ListDataScreen> {
  double subtotal = 0.0;
  double totalBill = 0.0;
  Map<String, double> owes = {};

  @override
  void initState() {
    super.initState();
    _calculateSplit();
  }

  void _calculateSplit() {
    for (var person in TempData.people) {
      owes[person] = 0.0;
    }

    for (var item in TempData.items) {
      double price = (item['price'] as num).toDouble();
      subtotal += price;

      List<String> assigned = List<String>.from(item['assignedTo']);
      if (assigned.isNotEmpty) {
        double splitPrice = price / assigned.length;
        for (var person in assigned) {
          if (owes.containsKey(person)) {
            owes[person] = owes[person]! + splitPrice;
          }
        }
      }
    }

    if (TempData.people.isNotEmpty && TempData.tax > 0) {
      double taxPerPerson = TempData.tax / TempData.people.length;
      for (var person in TempData.people) {
        owes[person] = owes[person]! + taxPerPerson;
      }
    }

    totalBill = subtotal + TempData.tax;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Payment summary",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              TempData.sessionName.isNotEmpty ? TempData.sessionName : '-',
              style: const TextStyle(color: Colors.black54, fontSize: 14),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E7A72),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total bill',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rp ${totalBill.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${TempData.people.length} people • ${TempData.items.length} items',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Subtotal Tagihan',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'Rp ${subtotal.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              if (TempData.tax > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Pajak',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Rp ${TempData.tax.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              const Divider(height: 32),
              const Text(
                'Each person pays',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (TempData.people.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 32.0),
                    child: Text(
                      'Belum ada data untuk dihitung',
                      style: TextStyle(color: Colors.black45, fontSize: 16),
                    ),
                  ),
                )
              else
                ...TempData.people.map(
                  (person) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal.shade100,
                      child: Text(
                        person[0].toUpperCase(),
                        style: TextStyle(color: Colors.teal.shade800),
                      ),
                    ),
                    title: Text(
                      person,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      'Rp ${owes[person]!.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.teal.shade700,
                  side: const BorderSide(color: Colors.teal),
                ),
                onPressed: () =>
                    Navigator.of(context).popUntil((route) => route.isFirst),
                icon: const Icon(Icons.home_outlined),
                label: const Text('Home'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: const Color(0xFF1E7A72),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () async {
                  try {
                    await FirebaseFirestore.instance
                        .collection('sessions')
                        .add({
                          'session_name': TempData.sessionName.isNotEmpty
                              ? TempData.sessionName
                              : 'Sesi Tanpa Nama',
                          'date': TempData.sessionDate.isNotEmpty
                              ? TempData.sessionDate
                              : '',
                          'total_bill': totalBill,
                          'participants': TempData.people,
                          'items': TempData.items,
                          'created_at': DateTime.now().toIso8601String(),
                        });

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('yeay data berhasil disimpan'),
                        ),
                      );
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Gagal menyimpan: $e')),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.bookmark_added_outlined),
                label: const Text(
                  'Save bill',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
