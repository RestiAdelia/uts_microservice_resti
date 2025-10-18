import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:appberitaa_flutter/api/pegawai_service.dart';
import 'package:appberitaa_flutter/model/model_pegawai.dart';

class DetailPegawaiPage extends StatefulWidget {
  final int id;

  const DetailPegawaiPage({Key? key, required this.id}) : super(key: key);

  @override
  State<DetailPegawaiPage> createState() => _DetailPegawaiPageState();
}

class _DetailPegawaiPageState extends State<DetailPegawaiPage> {
  Datum? pegawai;
  bool loading = true;
  bool error = false;

  @override
  void initState() {
    super.initState();
    loadDetail();
  }

  Future<void> loadDetail() async {
    try {
      final data = await PegawaiService.getPegawaiDetail(widget.id);
      setState(() {
        pegawai = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = true;
        loading = false;
      });
    }
  }

  String formatTanggal(DateTime tgl) {
    return DateFormat('dd MMM yyyy, HH:mm').format(tgl);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Pegawai"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error
              ? const Center(
                  child: Text(
                    "Gagal memuat data.",
                    style: TextStyle(color: Colors.red),
                  ),
                )
              : pegawai == null
                  ? const Center(child: Text("Data tidak ditemukan"))
                  : Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 30,
                                    backgroundColor: Colors.teal,
                                    child: Icon(Icons.person,
                                        color: Colors.white, size: 35),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      pegawai!.name,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              buildInfo("Jabatan", pegawai!.position),
                              buildInfo("No. Telepon", pegawai!.phone),
                              buildInfo("Email", pegawai!.email),
                              buildInfo("Alamat", pegawai!.address),
                              const Divider(height: 30),
                              buildInfo(
                                "Dibuat",
                                formatTanggal(pegawai!.createdAt),
                              ),
                              buildInfo(
                                "Diperbarui",
                                formatTanggal(pegawai!.updatedAt),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
    );
  }

  Widget buildInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              "$label:",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "-",
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
