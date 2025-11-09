import 'package:flutter/material.dart';
import 'story.dart';
import 'reading_page.dart';
import 'library.dart';
import 'write/write_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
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

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
body: _selectedIndex == 0
    ? _buildHomeContent()
    : _selectedIndex == 1
        ? _buildSearchContent()
        : _selectedIndex == 2
            ? LibraryPage()
            : WriteContent(), // Assuming you have a LibraryPage widget
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search), 
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books), 
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit),
            label: 'Write',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    final screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  'assets/images/logo 2.png',
                  width: 80,
                  height: 80,
                ),
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.purple,
                      child: Text("A", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "Popular Story",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: screenHeight * 0.25,
            child: PageView.builder(
              itemCount: 3,
              controller: PageController(viewportFraction: 0.8),
              itemBuilder: (context, index) {
                final List<String> images = [
                  "assets/images/bucin 1.jpg",
                  "assets/images/bucin 2.jpg",
                  "assets/images/bucin 3.jpg",
                ];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(images[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "Top Picks for You",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final List<String> bookImages = [
                  "assets/images/top1.jpg",
                  "assets/images/top2.jpg",
                  "assets/images/top3.jpg",
                  "assets/images/top4.jpg",
                  "assets/images/top5.jpg",
                ];
                final List<String> categories = ["Sahabat", "Relationship", "Horor", "Fantasy", "Cinta"];
                final List<String> titles = [
                  "Sahabat kok Romantis", 
                  "Married with a Young", 
                  "Swords and Shields", 
                  "Nevermore", 
                  "Beautiful Day"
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

                return GestureDetector(
                  onTap: () {
                    // Navigasi ke halaman ReadingPage dengan data cerita
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReadingPage(
                          story: Story(
                            title: titles[index],  
                            author: authors[index],  
                            imageUrl: bookImages[index],  
                            content: content[index], 
                            categories: categories[index],   
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 120,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            bookImages[index],
                            fit: BoxFit.cover,
                            width: 120,
                            height: 160,
                          ),
                        ),
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: _CategoryChip(label: categories[index]),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "New Free Parts Weekly",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final List<String> weeklyImages = [
                  "assets/images/free1.jpg",
                  "assets/images/free2.jpg",
                  "assets/images/free3.jpg",
                  "assets/images/free4.jpg",
                ];
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  width: 180,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      weeklyImages[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              "Pilihan Editor",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final List<String> bookImages = [
                  "assets/images/pilihan1.jpg",
                  "assets/images/pilihan2.jpg",
                  "assets/images/pilihan3.jpg",
                  "assets/images/pilihan4.jpg",
                  "assets/images/pilihan5.jpg",
                ];
                final List<String> categories = ["Sahabat", "Relationship", "Horor", "Fantasy", "Cinta"];
                final List<String> titles = [
                  "Ethiopia", 
                  "Ezaquel", 
                  "Behind The Bookcase", 
                  "Aku Tak Membenci Hujan", 
                  "Eccedentesias"
                ];
                final List<String> content = [
                  "Content of Story 1. Full of adventure and love.",
                  "Content of Story 2. A deep dive into relationships.",
                  "Content of Story 3. Horror and mystery abound.",
                  "Content of Story 4. Fantasy and imagination run wild.",
                  "Content of Story 5. An intense love story with twists."
                ];
                final List<String> authors = [
                  "Nelvimars", "Author 2", "Author 3", "Author 4", "Itakrn"
                ];
                return GestureDetector(
                  onTap: () {
                    // Navigasi ke halaman ReadingPage dengan data cerita
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReadingPage(
                          story: Story(
                            title: titles[index],  
                            author: authors[index],  
                            imageUrl: bookImages[index],  
                            content: content[index],  
                            categories: categories[index],   
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 120,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            bookImages[index],
                            fit: BoxFit.cover,
                            width: 120,
                            height: 160,
                          ),
                        ),
                        Positioned(
                          bottom: 8,
                          left: 8,
                          child: _CategoryChip(label: categories[index]),
                        ),
                      ],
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

  // Page untuk halaman pencarian
  Widget _buildSearchContent() {
    final filteredIndexes = _filterStories();

    return Column(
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
              final List<String> titles = [
                "Sahabat kok Romantis", 
                "Married with a Young", 
                "Swords and Shields", 
                "Nevermore", 
                "Beautiful Day"
              ];
              final List<String> authors = [
                "Fiki (Mengkay)", "Zefmon", "Esther", "Samshore", "Intan Resvi"
              ];
              final List<String> bookImages = [
                "assets/images/top1.jpg",
                "assets/images/top2.jpg",
                "assets/images/top3.jpg",
                "assets/images/top4.jpg",
                "assets/images/top5.jpg",
              ];
              final List<String> content = [
                "Content of Story 1. Full of adventure and love.",
                "Content of Story 2. A deep dive into relationships.",
                "Content of Story 3. Horror and mystery abound.",
                "Content of Story 4. Fantasy and imagination run wild.",
                "Content of Story 5. An intense love story with twists."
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
                          categories: categories[storyIndex],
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
                  title: Text(
                    titles[storyIndex],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;

  const _CategoryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
