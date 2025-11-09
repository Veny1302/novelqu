import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'tambahData.dart';
import 'editData.dart';

class WriteContent extends StatefulWidget {
  const WriteContent({super.key});

  @override
  State<WriteContent> createState() => _WriteContentState();
}

class _WriteContentState extends State<WriteContent> {
  List _listData = [];

 Future _getData() async {
    try {
      final response =
          await http.get(Uri.parse("http://10.0.2.2/novelqu_server/read.php"));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _listData = data;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  Future _deleteData(String id) async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/novelqu_server/delete.php"),
        body: {"id": id},
      );
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data berhasil dihapus'), backgroundColor: Colors.green),
        );
        _getData(); // Refresh data setelah menghapus
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menghapus data'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Write",
          style: TextStyle(fontFamily: 'Serif', fontSize: 24, color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: _listData.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : ListView.builder(
              itemCount: _listData.length,
              itemBuilder: (context, index) {
                final item = _listData[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  elevation: 4,
                  color: Colors.grey[900],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => EditData(
                                    ListData: {
                                      "id": item['id'],
                                      "author": item['author'],
                                      "judul": item['judul'],
                                      "alamat": item['alamat'],
                                    },
                                  )));
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 100,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomLeft: Radius.circular(12),
                            ),
                            color: Colors.orange.shade100,
                          ),
                          child: item['user_image'] != null &&
                                  item['user_image'].isNotEmpty
                              ? ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                  ),
                                  child: Image.network(
                                    item['user_image'],
                                    fit: BoxFit.cover,
                                    width: 100,
                                    height: 140,
                                  ),
                                )
                              : const Center(
                                  child: Icon(Icons.person, size: 60, color: Colors.orange),
                                ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['judul'] ?? "Judul Tidak Tersedia",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Author: ${item['author']}",
                                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item['alamat'] ?? "Alamat tidak tersedia",
                                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Colors.grey[900],
                                  title: const Text("Hapus Data", style: TextStyle(color: Colors.white)),
                                  content: const Text(
                                    "Apakah Anda yakin ingin menghapus data ini?",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  actions: [
                                    TextButton(
                                      child: const Text("Batal", style: TextStyle(color: Colors.orange)),
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                                    TextButton(
                                      child: const Text("Hapus", style: TextStyle(color: Colors.red)),
                                      onPressed: () {
                                        Navigator.pop(context);
                                        _deleteData(item['id']);
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, size: 30, color: Colors.white),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const TambahData()));
        },
      ),
    );
  }
}
