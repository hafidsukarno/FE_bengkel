import 'package:flutter/material.dart';

class InspectionCreatePage extends StatefulWidget {
  const InspectionCreatePage({super.key});

  @override
  State<InspectionCreatePage> createState() => _InspectionCreatePageState();
}

class _InspectionCreatePageState extends State<InspectionCreatePage> {
  final TextEditingController nopolController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController odoController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  String? selectedSa;
  String? selectedKaru;

  final List<String> saList = ['Sari', 'Andi', 'Nur'];
  final List<String> karuList = ['Rudi', 'Budi'];

  final List<Map<String, dynamic>> masterParts = [
    {
      'partNo': '02344',
      'name': 'Oli Mesin',
      'price': 75000,
      'stock': 20,
    },
    {
      'partNo': '03455',
      'name': 'Kampas Rem',
      'price': 150000,
      'stock': 12,
    },
  ];

  List<Map<String, dynamic>> partProblems = [];

  void addPartProblem() {
    if (partProblems.length >= 10) return;
    setState(() {
      partProblems.add({'part': null});
    });
  }

  void removePartProblem(int index) {
    setState(() => partProblems.removeAt(index));
  }

  void saveForm() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data inspeksi berhasil disimpan (dummy)'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Column(
        children: [

          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            color: const Color(0xFF111111),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Inspeksi Form',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // ================= BODY =================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  // FOTO MOBIL
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(Icons.camera_alt, color: Colors.grey, size: 40),
                    ),
                  ),

                  const SizedBox(height: 16),

                  buildInput(nopolController, 'No Polisi'),
                  buildDatePicker(),
                  buildInput(typeController, 'Tipe Kendaraan'),
                  buildInput(yearController, 'Tahun Kendaraan', TextInputType.number),
                  buildInput(odoController, 'Odometer', TextInputType.number),

                  buildDropdown('Nama SA', saList, selectedSa,
                      (v) => setState(() => selectedSa = v)),
                  buildDropdown('Nama KARU', karuList, selectedKaru,
                      (v) => setState(() => selectedKaru = v)),

                  const SizedBox(height: 24),

                  // ================= PART PROBLEM HEADER =================
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Part Problem',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: addPartProblem,
                        child: const Text(
                          '+ Tambah Part',
                          style: TextStyle(color: Colors.amber),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // ================= PART PROBLEM LIST =================
                  ...List.generate(partProblems.length, (i) {
                    final item = partProblems[i];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [

                          // FOTO + DROPDOWN
                          Row(
                            children: [

                              // FOTO PART
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E1E1E),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.camera_alt, color: Colors.grey),
                              ),

                              const SizedBox(width: 12),

                              // DROPDOWN
                              Expanded(
                                child: DropdownButtonFormField<Map<String, dynamic>>(
                                  dropdownColor: const Color(0xFF2A2A2A),
                                  decoration: inputDecoration('No Part'),
                                  items: masterParts.map((p) {
                                    return DropdownMenuItem(
                                      value: p,
                                      child: Text(
                                        '${p['name']} - ${p['partNo']}',
                                        style: const TextStyle(color: Colors.white),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (v) {
                                    setState(() {
                                      partProblems[i]['part'] = v;
                                    });
                                  },
                                ),
                              ),

                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.redAccent),
                                onPressed: () => removePartProblem(i),
                              ),
                            ],
                          ),

                          if (item['part'] != null) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                chip('Harga: Rp ${item['part']['price']}', Colors.amber),
                                const SizedBox(width: 8),
                                chip('Stok: ${item['part']['stock']}', Colors.greenAccent),
                              ],
                            ),
                          ],
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  // ================= BUTTON =================
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                          onPressed: saveForm,
                          child: const Text(
                            'Save',
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= HELPERS =================
  Widget buildInput(TextEditingController c, String label,
      [TextInputType type = TextInputType.text]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: type,
        style: const TextStyle(color: Colors.white),
        decoration: inputDecoration(label),
      ),
    );
  }

  Widget buildDropdown(
    String label,
    List<String> items,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        dropdownColor: const Color(0xFF2A2A2A),
        value: value,
        decoration: inputDecoration(label),
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e, style: const TextStyle(color: Colors.white)),
                ))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget buildDatePicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: selectedDate,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
          );
          if (picked != null) setState(() => selectedDate = picked);
        },
        child: InputDecorator(
          decoration: inputDecoration('Tanggal'),
          child: Text(
            selectedDate.toLocal().toString().split(' ')[0],
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.grey),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.amber, width: 2),
      ),
    );
  }

  Widget chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 12),
      ),
    );
  }
}
