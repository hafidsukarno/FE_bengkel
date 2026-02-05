import 'package:flutter/material.dart';
import 'sa_detail_page.dart';

class SaHomePage extends StatelessWidget {
  const SaHomePage({super.key});

  final List<Map<String, dynamic>> inspections = const [
    {
      'id': 14,
      'nopol': 'Q 5678 XYZ',
      'sa_name': 'Sari',
      'image': 'assets/logo.png',
    },
    {
      'id': 15,
      'nopol': 'B 1234 CD',
      'sa_name': 'Andi',
      'image': 'assets/logo.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Column(
        children: [
          // HEADER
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

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Selamat datang 👋',
                      style: TextStyle(color: Colors.grey)),
                  const Text('Service Advisor',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),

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
                      itemBuilder: (_, i) {
                        final item = inspections[i];

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Material(
                            color: const Color(0xFF2A2A2A),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.asset(item['image'],
                                      fit: BoxFit.cover),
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
                                      Text("SA: ${item['sa_name']}",
                                          style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12)),
                                      const SizedBox(height: 8),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 34,
                                        child: ElevatedButton(
                                          style:
                                              ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.amber),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    SaDetailPage(
                                                        id: item['id']),
                                              ),
                                            );
                                          },
                                          child: const Text("Detail",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight:
                                                      FontWeight.bold)),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
