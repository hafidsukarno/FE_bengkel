import 'package:flutter/material.dart';
import 'inspection_create_page.dart';
import 'inspection_edit_page.dart';

class MekanikHomePage extends StatefulWidget {
  const MekanikHomePage({super.key});

  @override
  State<MekanikHomePage> createState() => _MekanikHomePageState();
}

class _MekanikHomePageState extends State<MekanikHomePage> {
  // ================= DUMMY DATA =================
  final List<Map<String, dynamic>> inspections = [
    {
      'nopol': 'Q 5678 XYZ',
      'status': 'DONE',
      'sa_name': 'Sari',
      'karu_name': 'Rudi',
      'type': 'Xenia',
      'year': 2021,
      'odo': 45000,
      'date': DateTime.now(),
      'image': 'assets/logo.png',
      'actions': [
        {
          'partNo': '02344',
          'name': 'Oli Mesin',
          'price': 75000,
          'stock': 20,
        },
      ]
    },
    {
      'nopol': 'B 1234 CD',
      'status': 'PROCESS',
      'sa_name': 'Andi',
      'karu_name': 'Budi',
      'type': 'Avanza',
      'year': 2020,
      'odo': 62000,
      'date': DateTime.now(),
      'image': 'assets/logo.png',
      'actions': []
    },
  ];

  // ================= DELETE =================
  void deleteInspection(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF2A2A2A),
        title:
            const Text('Hapus Data', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Yakin ingin menghapus data ini?',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () {
              setState(() => inspections.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // ================= DETAIL TINDAKAN =================
  void showTindakan(Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: const Color(0xFF2A2A2A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tindakan Perbaikan',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Nopol: ${data['nopol']}',
                  style: const TextStyle(color: Colors.grey)),
              Text('SA: ${data['sa_name']}',
                  style: const TextStyle(color: Colors.grey)),
              const Divider(color: Colors.white24),

              if (data['actions'].isEmpty)
                const Text('Belum ada tindakan',
                    style: TextStyle(color: Colors.grey)),

              ...data['actions'].map<Widget>((act) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(act['name'],
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                        Text('Harga: Rp ${act['price']}',
                            style:
                                const TextStyle(color: Colors.grey)),
                        Text('Stok: ${act['stock']}',
                            style: const TextStyle(
                                color: Colors.greenAccent)),
                      ],
                    ),
                  ),
                );
              }).toList(),

              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup',
                      style: TextStyle(color: Colors.black)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const InspectionCreatePage(),
            ),
          );
        },
      ),

      body: Column(
        children: [
          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            color: const Color(0xFF111111),
            child: Row(
              children: [
                Image.asset('assets/logo.png', height: 36),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Daihatsu Pangeran Jayakarta',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // ================= BODY =================
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== SELAMAT DATANG =====
                  const Text(
                    'Selamat datang 👋',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const Text(
                    'Mekanik',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ===== GRID =====
                  Expanded(
                    child: GridView.builder(
                      itemCount: inspections.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.72,
                      ),
                      itemBuilder: (context, index) {
                        final item = inspections[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: Image.asset(
                                  item['image'],
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(item['nopol'],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                                FontWeight.bold)),
                                    Text(
                                      'Status: ${item['status']}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: item['status'] ==
                                                'DONE'
                                            ? Colors.greenAccent
                                            : Colors.orangeAccent,
                                      ),
                                    ),
                                    Text(
                                      'SA: ${item['sa_name']}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: SizedBox(
                                            height: 34,
                                            child: ElevatedButton(
                                              style:
                                                  ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.amber,
                                              ),
                                              onPressed: () =>
                                                  showTindakan(item),
                                              child: const Text(
                                                'Tindakan',
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color:
                                                  Colors.blueAccent,
                                              size: 20),
                                          onPressed: () async {
                                            final result =
                                                await Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    InspectionEditPage(
                                                  inspection: item,
                                                ),
                                              ),
                                            );
                                            if (result != null) {
                                              setState(() {
                                                inspections[index] =
                                                    result;
                                              });
                                            }
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                              Icons.delete,
                                              color:
                                                  Colors.redAccent,
                                              size: 20),
                                          onPressed: () =>
                                              deleteInspection(
                                                  index),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
