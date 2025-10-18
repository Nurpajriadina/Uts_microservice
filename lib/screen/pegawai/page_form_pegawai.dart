import 'package:flutter/material.dart';
import 'package:appberitaa_flutter/api/pegawai_service.dart';
import 'package:appberitaa_flutter/model/model_pegawai.dart';

class FormPegawaiPage extends StatefulWidget {
  final Datum? editPegawai;

  const FormPegawaiPage({Key? key, this.editPegawai}) : super(key: key);

  @override
  State<FormPegawaiPage> createState() => _FormPegawaiPageState();
}

class _FormPegawaiPageState extends State<FormPegawaiPage> {
  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final positionCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.editPegawai != null) {
      final p = widget.editPegawai!;
      nameCtrl.text = p.name;
      positionCtrl.text = p.position;
      phoneCtrl.text = p.phone;
      emailCtrl.text = p.email;
      addressCtrl.text = p.address;
    }
  }

  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final pegawai = Datum(
      id: widget.editPegawai?.id ?? 0,
      name: nameCtrl.text.trim(),
      position: positionCtrl.text.trim(),
      phone: phoneCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    bool success = widget.editPegawai == null
        ? await PegawaiService.addPegawai(pegawai)
        : await PegawaiService.updatePegawai(pegawai);

    setState(() => loading = false);

    if (!mounted) return;

    if (success) {
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.brown.shade50,
          title: Text("Berhasil", style: TextStyle(color: Colors.brown.shade700)),
          content: Text(
            widget.editPegawai == null
                ? "Pegawai berhasil ditambahkan!"
                : "Pegawai berhasil diperbarui!",
            style: TextStyle(color: Colors.brown.shade600),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK", style: TextStyle(color: Colors.brown.shade700)),
            ),
          ],
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Gagal menyimpan data, coba lagi."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editPegawai != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Pegawai" : "Tambah Pegawai"),
        centerTitle: true,
        backgroundColor: Colors.brown.shade400,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "Nama Lengkap",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.brown.shade50,
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Nama wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: positionCtrl,
                decoration: InputDecoration(
                  labelText: "Jabatan",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.brown.shade50,
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Jabatan wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "No. Telepon",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.brown.shade50,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.brown.shade50,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: addressCtrl,
                decoration: InputDecoration(
                  labelText: "Alamat",
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.brown.shade50,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: loading ? null : submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: loading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save, color: Colors.white),
                  label: Text(
                    loading ? "Menyimpan..." : "Simpan",
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
