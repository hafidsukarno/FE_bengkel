import 'package:flutter/material.dart';
import 'part_create_page.dart';
import 'part_edit_page.dart';

class PartHomePage extends StatefulWidget {
  const PartHomePage({super.key});

  @override
  State<PartHomePage> createState() => _PartHomePageState();
}

class _PartHomePageState extends State<PartHomePage> {

  // ================= DUMMY DATA PART =================
  final List<Map<String, dynamic>> parts = [
    {
      'partNo': 'PRT-001',
      'name': 'Oli Mesin',
      'stock': 20,
      'price': 75000,
      'image': 'assets/logo.png',
    },
    {
      'partNo': 'PRT-002',
      'name': 'Kampas Rem',
      'stock': 12,
      'price': 150000,
      'image': 'assets/logo.png',
    },
    {
      'partNo': 'PRT-003',
      'name': 'Filter Udara',
      'stock': 8,
      'price': 65000,
      'image': 'assets/logo.png',
    },
    {
      'partNo': 'PRT-004',
      'name': 'Aki Mobil',
      'stock': 5,
      'price': 1200000,
      'image': 'assets/logo.png',
    },
  ];

  void deletePart(int index) {
    setState(() {
      parts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),

      // ================= BUTTON CREATE =================
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          final newPart = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const PartCreatePage(),
            ),
          );

          if (newPart != null) {
            setState(() {
              parts.add(newPart);
            });
          }
        },
      ),

      body: Column(
        children: [

          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.only(
              top: 40,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF111111),
              boxShadow: [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Image.asset('assets/logo.png', height: 36),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Daihatsu Pangeran Jayakarta',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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

                  const Text(
                    'Selamat datang 👋',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const Text(
                    'Pengurus Part / Bahan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= GRID =================
                  Expanded(
                    child: GridView.builder(
                      itemCount: parts.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.72,
                      ),
                      itemBuilder: (context, index) {
                        final part = parts[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              // IMAGE
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(16),
                                  ),
                                  child: Image.asset(
                                    part['image'],
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              // INFO
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [

                                    // PART NO
                                    Text(
                                      part['partNo'],
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 2),

                                    Text(
                                      part['name'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      'Stok: ${part['stock']}',
                                      style: TextStyle(
                                        color: part['stock'] > 0
                                            ? Colors.greenAccent
                                            : Colors.redAccent,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      'Rp ${part['price']}',
                                      style: const TextStyle(
                                        color: Colors.amber,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    // EDIT & DELETE
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [

                                        IconButton(
                                          icon: const Icon(
                                            Icons.edit,
                                            color: Colors.amber,
                                            size: 20,
                                          ),
                                          onPressed: () async {
                                            final updatedPart =
                                                await Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    PartEditPage(part: part),
                                              ),
                                            );

                                            if (updatedPart != null) {
                                              setState(() {
                                                parts[index] = updatedPart;
                                              });
                                            }
                                          },
                                        ),

                                        IconButton(
                                          icon: const Icon(
                                            Icons.delete,
                                            color: Colors.redAccent,
                                            size: 20,
                                          ),
                                          onPressed: () => deletePart(index),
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
