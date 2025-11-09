import 'package:flutter/material.dart';
import 'write_content.dart';
import 'package:http/http.dart' as HTTP;

class TambahData extends StatefulWidget {
  const TambahData({super.key});
  @override
  State<TambahData> createState() => _TambahDataState();
}

class _TambahDataState extends State<TambahData> {
  final formkey = GlobalKey<FormState>();
  TextEditingController author = TextEditingController();
  TextEditingController judul = TextEditingController();
  TextEditingController alamat = TextEditingController();

  Future _simpan() async {
    final response = await HTTP
        .post(Uri.parse("http://10.0.2.2/novelqu_server/create.php"), body: {
      "author": author.text,
      "judul": judul.text,
      "alamat": alamat.text,
    });
    if (response.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tambah Data",
          style: TextStyle(color: Colors.white),
        ),
         backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: Colors.black, // Background hitam
        padding: const EdgeInsets.all(10),
        child: Form(
          key: formkey,
          child: Column(
            children: [
              const SizedBox(height: 30),
              // Author Field
              TextFormField(
                controller: author,
                style: const TextStyle(color: Colors.white), // Warna teks putih
                decoration: InputDecoration(
                  hintText: "Author",
                  hintStyle: const TextStyle(color: Colors.grey), // Warna placeholder
                  filled: true,
                  fillColor: Colors.grey[900], // Background field
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Author Tidak Boleh Kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              // Judul Field
              TextFormField(
                controller: judul,
                style: const TextStyle(color: Colors.white), // Warna teks putih
                decoration: InputDecoration(
                  hintText: "Judul",
                  hintStyle: const TextStyle(color: Colors.grey), // Warna placeholder
                  filled: true,
                  fillColor: Colors.grey[900], // Background field
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Judul Tidak Boleh Kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              // Alamat Field
              TextFormField(
                controller: alamat,
                style: const TextStyle(color: Colors.white), // Warna teks putih
                decoration: InputDecoration(
                  hintText: "Alamat",
                  hintStyle: const TextStyle(color: Colors.grey), // Warna placeholder
                  filled: true,
                  fillColor: Colors.grey[900], // Background field
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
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
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    _simpan().then((value) {
                      final snackBar = SnackBar(
                        content: Text(
                          value
                              ? 'DATA BERHASIL DISIMPAN'
                              : 'DATA GAGAL DISIMPAN',
                          style: const TextStyle(color: Colors.white), // Warna teks di SnackBar
                        ),
                        backgroundColor: value ? Colors.green : Colors.red,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    });
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: ((context) => WriteContent())),
                        (route) => false);
                  }
                },
                child: const Text(
                  "SIMPAN",
                  style: TextStyle(
                    color: Colors.white, // Warna teks putih pada tombol
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
