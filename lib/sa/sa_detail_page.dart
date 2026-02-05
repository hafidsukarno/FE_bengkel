import 'package:flutter/material.dart';

class SaDetailPage extends StatelessWidget {
  final int id;
  const SaDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final inspection = {
      "nopol": "Q 5678 XYZ",
      "type": "Xenia",
      "tahun": 2022,
      "odo": 12000,
      "tanggal": "10 Feb 2026",
      "status": "DONE",
      "sa": "Sari",
      "mekanik": "Andi",
      "karu": "Rudi",
      "total": 75000,
      "car_icon": "assets/logo.png"
    };

    final parts = [
      {
        "name": "Oli Mesin",
        "qty": 1,
        "harga": 75000,
        "tindakan": "diganti",
        "status": "selesai",
        "subtotal": 75000
      },
      {
        "name": "Oli Samping",
        "qty": 5,
        "harga": 75000,
        "tindakan": "tidak diganti",
        "status": "selesai",
        "subtotal": 0
      }
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111111),
        title: const Text("Detail Inspection"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== CAR ICON =====
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  inspection['car_icon'].toString(),
                  height: 110,
                ),
              ),
            ),
            const SizedBox(height: 16),

            info("Nopol", inspection['nopol'].toString()),
            info("SA", inspection['sa'].toString()),
            info("Mekanik", inspection['mekanik'].toString()),
            info("Karu", inspection['karu'].toString()),
            info("Status", inspection['status'].toString()),

            const SizedBox(height: 14),

            // ===== PART LIST =====
            Expanded(
              child: ListView(
                children: parts.map((p) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p['name'].toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 6),
                        rowText("Qty", p['qty']),
                        rowText("Harga", "Rp ${p['harga']}"),
                        rowText("Tindakan", p['tindakan']),
                        rowText("Status", p['status']),
                        const Divider(color: Colors.white12),
                        Text(
                          "Subtotal : Rp ${p['subtotal']}",
                          style: const TextStyle(
                              color: Colors.amber,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            // ===== TOTAL =====
            Container(
              padding: const EdgeInsets.all(12),
              child: Text(
                "TOTAL : Rp ${inspection['total']}",
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            // ===== PDF BUTTON =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style:
                    ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                onPressed: () {},
                child: const Text(
                  "Download PDF",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget info(String label, String val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text("$label : ",
              style: const TextStyle(color: Colors.grey)),
          Text(val,
              style: const TextStyle(color: Colors.white))
        ],
      ),
    );
  }

  Widget rowText(String label, dynamic val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        "$label : $val",
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
    );
  }
}
