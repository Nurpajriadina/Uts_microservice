import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:appberitaa_flutter/api/pegawai_service.dart';
import 'package:appberitaa_flutter/model/model_pegawai.dart';
import 'package:appberitaa_flutter/screen/pegawai/page_form_pegawai.dart';
import 'package:appberitaa_flutter/screen/pegawai/page_detail_pegawai.dart';

class ListPegawaiPage extends StatefulWidget {
  const ListPegawaiPage({Key? key}) : super(key: key);

  @override
  State<ListPegawaiPage> createState() => _ListPegawaiPageState();
}

class _ListPegawaiPageState extends State<ListPegawaiPage> {
  late Future<ModelPegawai?> futurePegawai;

  @override
  void initState() {
    super.initState();
    futurePegawai = PegawaiService.getPegawaiList();
  }

  void refreshData() {
    setState(() {
      futurePegawai = PegawaiService.getPegawaiList();
    });
  }

  void deletePegawai(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Apakah kamu yakin ingin menghapus pegawai ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.brown.shade400),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    bool success = await PegawaiService.deletePegawai(id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? "Pegawai berhasil dihapus" : "Gagal menghapus pegawai"),
        backgroundColor: success ? Colors.brown.shade300 : Colors.red.shade300,
      ),
    );
    if (success) refreshData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Pegawai"),
        centerTitle: true,
        backgroundColor: Colors.brown.shade400,
      ),
      body: FutureBuilder<ModelPegawai?>(
        future: futurePegawai,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(
              color: Colors.brown,
            ));
          } else if (snapshot.hasError || snapshot.data == null) {
            return Center(
                child: Text(
              "Gagal memuat data.",
              style: TextStyle(color: Colors.brown.shade700),
            ));
          } else if (snapshot.data!.data.isEmpty) {
            return Center(
                child: Text(
              "Belum ada data pegawai.",
              style: TextStyle(color: Colors.brown.shade700),
            ));
          }

          final pegawaiList = snapshot.data!.data;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: pegawaiList.length,
            itemBuilder: (context, index) {
              final pegawai = pegawaiList[index];
              return Card(
                color: Colors.brown.shade50,
                elevation: 3,
                child: ListTile(
                  title: Text(
                    pegawai.name,
                    style: TextStyle(color: Colors.brown.shade700),
                  ),
                  subtitle: Text(
                    pegawai.position,
                    style: TextStyle(color: Colors.brown.shade400),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPegawaiPage(id: pegawai.id),
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  FormPegawaiPage(editPegawai: pegawai),
                            ),
                          );
                          refreshData();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Color.fromARGB(255, 224, 112, 112)),
                        onPressed: () => deletePegawai(pegawai.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown.shade400,
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormPegawaiPage()),
          );
          refreshData();
        },
      ),
    );
  }
}
