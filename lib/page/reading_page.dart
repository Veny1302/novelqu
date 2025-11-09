import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'story.dart';

class ReadingPage extends StatefulWidget {
  final Story story;

  const ReadingPage({super.key, required this.story});

  @override
  _ReadingPageState createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  List<Story> library = [];

  @override
  void initState() {
    super.initState();
    _loadLibrary();
  }

  // Memuat library dari SharedPreferences
  void _loadLibrary() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? libraryJson = prefs.getString('library');
      if (libraryJson != null && libraryJson.isNotEmpty) {
        List<dynamic> decodedList = json.decode(libraryJson);
        setState(() {
          library = decodedList.map((e) => Story.fromJson(e)).toList();
        });
      }
    } catch (e) {
      print('Error loading library: $e');
    }
  }

  // Menyimpan library ke SharedPreferences
  void _saveLibrary() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> jsonList = library.map((story) => story.toJson()).toList();
      String jsonString = json.encode(jsonList);
      await prefs.setString('library', jsonString);
    } catch (e) {
      print('Error saving library: $e');
    }
  }

  // Menambahkan cerita ke library
  void _addToLibrary(Story story) {
    if (!library.any((s) => s.title == story.title)) {
      setState(() {
        library.add(story);
      });
      _saveLibrary();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Story added to Library!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Story already in Library!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Story Details',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              if (value == 'library') {
                _addToLibrary(widget.story);
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem<String>(
                  value: 'library',
                  child: Text('Add to Library'),
                ),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                widget.story.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 16.0),
              Text(
                widget.story.title,
                style: const TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'by ${widget.story.author}',
                style: TextStyle(
                  fontSize: 16.0,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Category: ${widget.story.categories}',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                widget.story.content,
                style: const TextStyle(fontSize: 16.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
