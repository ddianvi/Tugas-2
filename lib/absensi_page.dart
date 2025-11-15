import 'package:flutter/material.dart';
import 'absensi_service.dart';

class AbsensiPage extends StatefulWidget {
  const AbsensiPage({super.key});

  @override
  State<AbsensiPage> createState() => _AbsensiPageState();
}

class _AbsensiPageState extends State<AbsensiPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller input
  final TextEditingController nama = TextEditingController();
  final TextEditingController nim = TextEditingController();
  final TextEditingController kelas = TextEditingController();
  final TextEditingController device = TextEditingController();

  String? jenisKelamin;

  // Fungsi untuk submit form
  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    final response = await AbsensiService.kirimData(
      nama: nama.text,
      nim: nim.text,
      kelas: kelas.text,
      jenisKelamin: jenisKelamin!,
      device: device.text,
    );

    // Tampilkan hasil response
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(response.title),
        content: Text(response.message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Absensi")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              inputField("Nama", nama),
              inputField("NIM", nim),
              inputField("Kelas", kelas),

              DropdownButtonFormField(
                value: jenisKelamin,
                items: const [
                  DropdownMenuItem(value: "Laki-Laki", child: Text("Laki-Laki")),
                  DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
                ],
                onChanged: (value) => jenisKelamin = value,
                decoration: const InputDecoration(labelText: "Jenis Kelamin"),
                validator: (v) => v == null ? "Pilih jenis kelamin" : null,
              ),

              const SizedBox(height: 16),
              inputField("Device", device),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: submit,
                child: const Text("Submit"),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Widget kecil untuk bikin UI lebih clean
  Widget inputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
        validator: (v) => v!.isEmpty ? "$label wajib diisi" : null,
      ),
    );
  }
}
