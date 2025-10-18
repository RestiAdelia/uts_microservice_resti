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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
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
        backgroundColor: success ? Colors.green : Colors.red,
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
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<ModelPegawai?>(
        future: futurePegawai,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError || snapshot.data == null) {
            return const Center(child: Text("Gagal memuat data."));
          } else if (snapshot.data!.data.isEmpty) {
            return const Center(child: Text("Belum ada data pegawai."));
          }

          final pegawaiList = snapshot.data!.data;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: pegawaiList.length,
            itemBuilder: (context, index) {
              final pegawai = pegawaiList[index];
              return Card(
                elevation: 3,
                child: ListTile(
                  title: Text(pegawai.name),
                  subtitle: Text(pegawai.position),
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
                        icon: const Icon(Icons.delete, color: Colors.red),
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
        backgroundColor: Colors.teal,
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
