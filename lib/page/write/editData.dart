import 'package:flutter/material.dart';
import 'write_content.dart';
import 'package:http/http.dart' as HTTP;

class EditData extends StatefulWidget {
  final Map ListData;
  EditData({super.key, required this.ListData});

  @override
  State<EditData> createState() => _EditDataState();
}

class _EditDataState extends State<EditData> {
  final formkey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController author = TextEditingController();
  TextEditingController judul = TextEditingController();
  TextEditingController alamat = TextEditingController();

  Future _update() async {
    final respone = await HTTP.post(
      Uri.parse("http://10.0.2.2/novelqu_server/update.php"),
      body: {
        "id": id.text,
        "author": author.text,
        "judul": judul.text,
        "alamat": alamat.text,
      },
    );
    if (respone.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    id.text = widget.ListData['id'];
    author.text = widget.ListData['author'];
    judul.text = widget.ListData['judul'];
    alamat.text = widget.ListData['alamat'];
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Data",
          style: TextStyle(fontFamily: 'Serif', fontSize: 24, color: Colors.white),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white), // Panah kembali putih
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        color: Colors.black, // Background hitam
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Edit Informasi Novel",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 16),
              // Author Field
              TextFormField(
                controller: author,
                style: const TextStyle(fontSize: 16, color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Author",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Author Tidak Boleh Kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              // Judul Field
              TextFormField(
                controller: judul,
                style: const TextStyle(fontSize: 16, color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Judul",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Judul Tidak Boleh Kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              // Alamat Field
              TextFormField(
                controller: alamat,
                style: const TextStyle(fontSize: 16, color: Colors.white),
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Alamat",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Alamat Tidak Boleh Kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      _update().then((value) {
                        final snackBar = SnackBar(
                          content: Text(
                            value
                                ? 'DATA BERHASIL DIUPDATE'
                                : 'DATA GAGAL DIUPDATE',
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: value ? Colors.green : Colors.red,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(snackBar);
                      });
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => WriteContent()),
                        (route) => false,
                      );
                    }
                  },
                  child: const Text(
                    "UPDATE",
                    style: TextStyle(fontSize: 16, color: Colors.white),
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
