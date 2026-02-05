import 'package:flutter/material.dart';

class PartCreatePage extends StatefulWidget {
  const PartCreatePage({super.key});

  @override
  State<PartCreatePage> createState() => _PartCreatePageState();
}

class _PartCreatePageState extends State<PartCreatePage> {
  final TextEditingController partNoController = TextEditingController();
  final TextEditingController partNameController = TextEditingController();
  final TextEditingController stockController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  void showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
      ),
    );
  }

  void handleSave() {
    if (partNoController.text.isEmpty ||
        partNameController.text.isEmpty ||
        stockController.text.isEmpty ||
        priceController.text.isEmpty) {
      showSnackBar('Semua field wajib diisi!', Colors.red);
      return;
    }

    // DUMMY SAVE
    showSnackBar('Part berhasil ditambahkan ✅', Colors.green);

    Future.delayed(const Duration(seconds: 1), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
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
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Tambah Part',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  // ICON / IMAGE
                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Center(
                      child: Icon(Icons.camera_alt, color: Colors.grey, size: 40),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // PART NO
                  buildInput(
                    controller: partNoController,
                    label: 'Part No',
                  ),

                  const SizedBox(height: 12),

                  // PART NAME
                  buildInput(
                    controller: partNameController,
                    label: 'Part Name',
                  ),

                  const SizedBox(height: 12),

                  // STOCK
                  buildInput(
                    controller: stockController,
                    label: 'Stock',
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 12),

                  // PRICE
                  buildInput(
                    controller: priceController,
                    label: 'Harga',
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 24),

                  // BUTTON SAVE & CANCEL
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.grey),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: handleSave,
                          child: const Text(
                            'Save',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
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

  Widget buildInput({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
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
      ),
    );
  }
}
