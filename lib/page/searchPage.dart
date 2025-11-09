import 'package:flutter/material.dart';
import 'reading_page.dart';
import 'story.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // Filter stories berdasarkan query pencarian
  List<int> _filterStories() {
    final List<String> titles = [
      "Sahabat kok Romantis",
      "Married with a Young",
      "Swords and Shields",
      "Nevermore",
      "Beautiful Day"
    ];
    List<int> filteredIndexes = [];
    for (int i = 0; i < titles.length; i++) {
      if (titles[i].toLowerCase().contains(_searchQuery.toLowerCase())) {
        filteredIndexes.add(i);
      }
    }
    return filteredIndexes;
  }

  @override
  Widget build(BuildContext context) {
    final filteredIndexes = _filterStories();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Stories'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search stories...",
                hintStyle: TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredIndexes.length,
              itemBuilder: (context, index) {
                int storyIndex = filteredIndexes[index];

                final List<String> bookImages = [
                  "assets/images/top1.jpg",
                  "assets/images/top2.jpg",
                  "assets/images/top3.jpg",
                  "assets/images/top4.jpg",
                  "assets/images/top5.jpg",
                ];
                final List<String> titles = [
                  "Sahabat kok Romantis",
                  "Married with a Young",
                  "Swords and Shields",
                  "Nevermore",
                  "Beautiful Day"
                ];
                final List<String> descriptions = [
                  "Description for Story 1",
                  "Description for Story 2",
                  "Description for Story 3",
                  "Description for Story 4",
                  "Description for Story 5"
                ];
                final List<String> content = [
                  "Content of Story 1. Full of adventure and love.",
                  "Content of Story 2. A deep dive into relationships.",
                  "Content of Story 3. Horror and mystery abound.",
                  "Content of Story 4. Fantasy and imagination run wild.",
                  "Content of Story 5. An intense love story with twists."
                ];
                final List<String> authors = [
                  "Fiki (Mengkay)", "Zefmon", "Esther", "Samshore", "Intan Resvi"
                ];
                final List<String> categories = ["Sahabat", "Relationship", "Horor", "Fantasy", "Cinta"];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReadingPage(
                          story: Story(
                            title: titles[storyIndex],
                            author: authors[storyIndex],
                            imageUrl: bookImages[storyIndex],
                            content: content[storyIndex],
                            categories: categories[storyIndex], // Add categories here
                          ),
                        ),
                      ),
                    );
                  },
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        bookImages[storyIndex],
                        width: 60,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Adding space between the image and the title
                        const SizedBox(height: 8), // Space between image and title
                        Text(
                          titles[storyIndex],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4.0), // Space between title and description
                      child: Text(
                        descriptions[storyIndex],
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
