import 'package:flutter/material.dart';

class InspectionDetailPage extends StatefulWidget {
  const InspectionDetailPage({super.key});

  @override
  State<InspectionDetailPage> createState() => _InspectionDetailPageState();
}

class _InspectionDetailPageState extends State<InspectionDetailPage> {
  final Map<String, dynamic> inspection = {
    "id": 14,
    "nopol": "Q 5678 XYZ",
    "type_kendaraan": "Xenia",
    "tahun": 2022,
    "odometer": 12000,
    "tanggal": "2026-02-10",
    "car_icon": "assets/logo.png",
    "status": "DONE",
    "total": "450000",
    "sa_name": "Sari",
    "mekanik_name": "Andi"
  };

  final List<Map<String, dynamic>> parts = [
    {
      "part_no": "OLI001",
      "part_name": "Oli Mesin",
      "qty": 1,
      "photo": "assets/logo.png",
      "tanggal_perbaikan": null,
      "tindakan": null,
      "status": "belum"
    },
    {
      "part_no": "OLI002",
      "part_name": "Oli Samping",
      "qty": 5,
      "photo": null,
      "tanggal_perbaikan": null,
      "tindakan": null,
      "status": "belum"
    }
  ];

  Future<void> pickDate(int index) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        parts[index]['tanggal_perbaikan'] =
            picked.toLocal().toString().split(' ')[0];
      });
    }
  }

  void saveAll() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Semua tindakan berhasil disimpan"),
        backgroundColor: Colors.green,
      ),
    );
  }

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
                IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context)),
                const Text("Detail Inspection",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // FOTO MOBIL (diperkecil)
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        inspection['car_icon'],
                        height: 120,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  info("Nopol", inspection['nopol']),
                  info("SA", inspection['sa_name']),
                  info("Mekanik", inspection['mekanik_name']),
                  info("Tipe", inspection['type_kendaraan']),
                  info("Tahun", inspection['tahun'].toString()),
                  info("Odometer", inspection['odometer'].toString()),
                  info("Tanggal", inspection['tanggal']),
                  info("Status", inspection['status']),
                  info("Total", "Rp ${inspection['total']}"),

                  const SizedBox(height: 20),

                  const Text("Part Perbaikan",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 12),

                  ...List.generate(parts.length, (i) {
                    final p = parts[i];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: p['photo'] != null
                                    ? Image.asset(p['photo'],
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover)
                                    : Container(
                                        width: 60,
                                        height: 60,
                                        color: const Color(0xFF1E1E1E),
                                        child: const Icon(Icons.image,
                                            color: Colors.grey),
                                      ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        "${p['part_name']} (${p['part_no']})",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold)),
                                    Text("Qty: ${p['qty']}",
                                        style: const TextStyle(
                                            color: Colors.grey)),
                                  ],
                                ),
                              )
                            ],
                          ),

                          const SizedBox(height: 10),

                          InkWell(
                            onTap: () => pickDate(i),
                            child: InputDecorator(
                              decoration: deco("Tanggal Perbaikan"),
                              child: Text(
                                p['tanggal_perbaikan'] ?? "Pilih tanggal",
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          DropdownButtonFormField<String>(
                            value: p['tindakan'],
                            dropdownColor: const Color(0xFF2A2A2A),
                            decoration: deco("Tindakan"),
                            items: const [
                              DropdownMenuItem(
                                  value: "diganti",
                                  child: Text("Diganti",
                                      style: TextStyle(color: Colors.white))),
                              DropdownMenuItem(
                                  value: "tidak_diganti",
                                  child: Text("Tidak Diganti",
                                      style: TextStyle(color: Colors.white))),
                            ],
                            onChanged: (v) =>
                                setState(() => p['tindakan'] = v),
                          ),
                          const SizedBox(height: 8),

                          DropdownButtonFormField<String>(
                            value: p['status'],
                            dropdownColor: const Color(0xFF2A2A2A),
                            decoration: deco("Status Perbaikan"),
                            items: const [
                              DropdownMenuItem(
                                  value: "selesai",
                                  child: Text("Selesai",
                                      style: TextStyle(color: Colors.white))),
                              DropdownMenuItem(
                                  value: "belum",
                                  child: Text("Belum",
                                      style: TextStyle(color: Colors.white))),
                            ],
                            onChanged: (v) =>
                                setState(() => p['status'] = v),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber),
                          onPressed: saveAll,
                          child: const Text("Save",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text("$label : ",
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  InputDecoration deco(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.grey),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.amber),
      ),
    );
  }
}
