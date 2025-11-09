import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'story.dart';

class LibraryPage extends StatefulWidget {
  @override
  _LibraryPageState createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  List<Story> library = [];

  @override
  void initState() {
    super.initState();
    _loadLibrary(); // Memuat library saat halaman dibuka
  }

  // Memuat library dari SharedPreferences
  void _loadLibrary() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? libraryJson = prefs.getString('library');
    if (libraryJson != null) {
      List<dynamic> decodedList = json.decode(libraryJson);
      setState(() {
        library = decodedList.map((e) => Story.fromJson(e)).toList();
      });
    }
  }

  // Menyimpan perubahan library ke SharedPreferences
  void _saveLibrary() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String libraryJson = json.encode(library.map((e) => e.toJson()).toList());
    await prefs.setString('library', libraryJson);
  }

  // Menghapus story dari library
  void _deleteStory(int index) {
    setState(() {
      library.removeAt(index);
    });
    _saveLibrary(); // Simpan perubahan ke SharedPreferences
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('My Library', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: library.isEmpty
          ? const Center(
              child: Text(
                'No stories added yet',
                style: TextStyle(color: Colors.white),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.55,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: library.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    // Navigasi ke halaman detail cerita
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StoryDetailPage(story: library[index]),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              child: Image.network(
                                library[index].imageUrl,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
                              child: PopupMenuButton<int>(
                                icon: const Icon(
                                  Icons.more_vert,
                                  color: Colors.white,
                                ),
                                onSelected: (value) {
                                  if (value == 1) {
                                    _deleteStory(index); // Menghapus story saat "Delete" dipilih
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem<int>(
                                    value: 1,
                                    child: Text('Delete'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                library[index].title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                library[index].author,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class StoryDetailPage extends StatelessWidget {
  final Story story;

  const StoryDetailPage({required this.story});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(story.title),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mengubah ukuran gambar di halaman detail
            Image.network(
              story.imageUrl,
              height: 200, // Mengatur tinggi gambar menjadi lebih kecil
              width: double.infinity, // Menggunakan lebar penuh
              fit: BoxFit.cover, // Memastikan gambar tetap proporsional
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                story.title,
                style: const TextStyle(
                  color: Colors.black,  // Ensure title color is white
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                story.author,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                story.content,  // Pastikan Anda memiliki field 'content' di model Story
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: LibraryPage(),
  ));
}
