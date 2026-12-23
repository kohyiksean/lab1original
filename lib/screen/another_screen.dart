

import 'package:material_ui/material_ui.dart';

class AnotherScreen extends StatefulWidget {
  final Widget bottomBar;

  const AnotherScreen({
    super.key,
    required this.bottomBar,
  });

  @override
  State<AnotherScreen> createState() => _AnotherScreenState();
}

class _AnotherScreenState extends State<AnotherScreen> {

  String selectedCategory = 'All';

  String searchText = '';

  List<String> favourites = [];

  final List<Map<String, String>> technologies = [
    {
      'name': 'Java',
      'category': 'Programming',
      'description': 'Used for building applications.',
      'icon': 'coffee',
    },
    {
      'name': 'Python',
      'category': 'Programming',
      'description': 'Popular in AI and data science.',
      'icon': 'code',
    },
    {
      'name': 'Dart',
      'category': 'Mobile',
      'description': 'Programming language used by Flutter.',
      'icon': 'phone',
    },
    {
      'name': 'Flutter',
      'category': 'Mobile',
      'description': 'Framework for building mobile apps.',
      'icon': 'flutter',
    },
    {
      'name': 'Artificial Intelligence',
      'category': 'AI',
      'description': 'Technology that simulates human intelligence.',
      'icon': 'ai',
    },
    {
      'name': 'JavaScript',
      'category': 'Programming',
      'description': 'Widely used in web development.',
      'icon': 'web',
    },
  ];

  IconData getTechnologyIcon(String icon) {
    switch (icon) {
      case 'coffee':
        return Icons.coffee;
      case 'phone':
        return Icons.phone_android;
      case 'flutter':
        return Icons.flutter_dash;
      case 'ai':
        return Icons.smart_toy;
      case 'web':
        return Icons.language;
      default:
        return Icons.code;
    }
  }

  List<Map<String, String>> get filteredTechnologies {
    return technologies.where((tech) {
      bool matchesCategory =
          selectedCategory == 'All' ||
          tech['category'] == selectedCategory;

      bool matchesSearch =
          tech['name']!.toLowerCase().contains(
            searchText.toLowerCase(),
          );

      return matchesCategory && matchesSearch;
    }).toList();
  }

  void toggleFavourite(String name) {
    setState(() {
      if (favourites.contains(name)) {
        favourites.remove(name);
      } else {
        favourites.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text(
          'Tech Hub',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.computer,
                    color: Colors.white,
                    size: 40,
                  ),

                  SizedBox(height: 12),

                  Text(
                    'Explore Technology!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Discover programming languages '
                    'and interesting technologies.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search technology...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // Category Selection
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 8,
              children: ['All', 'Programming', 'Mobile', 'AI']
                  .map((category) {
                return ChoiceChip(
                  label: Text(category),

                  selected: selectedCategory == category,

                  selectedColor: Colors.blue.shade100,

                  onSelected: (selected) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // Technology List Heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Explore Technologies',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${filteredTechnologies.length} items',
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Technology Cards
            if (filteredTechnologies.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No technology found.'),
                ),
              )
            else
              ...filteredTechnologies.map((tech) {
                String name = tech['name']!;
                bool isFavourite = favourites.contains(name);

                return Card(
                  color: Colors.white,
                  elevation: 1,
                  margin: const EdgeInsets.only(bottom: 12),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),

                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade50,
                      child: Icon(
                        getTechnologyIcon(tech['icon']!),
                        color: Colors.blue,
                      ),
                    ),

                    title: Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(tech['description']!),
                    ),

                    trailing: IconButton(
                      icon: Icon(
                        isFavourite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: isFavourite
                            ? Colors.red
                            : Colors.grey,
                      ),

                      onPressed: () {
                        toggleFavourite(name);
                      },
                    ),
                  ),
                );
              }),

            const SizedBox(height: 20),

            // Favourite Count
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: BorderRadius.circular(12),
              ),

              child: Row(
                children: [
                  const Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),

                  const SizedBox(width: 10),

                  Text(
                    'My Favourites: ${favourites.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Technology Fact
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb,
                        color: Colors.orange,
                      ),

                      SizedBox(width: 8),

                      Text(
                        'Did You Know?',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Flutter allows developers to create '
                    'Android and iOS applications using '
                    'a single codebase!',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: widget.bottomBar,
    );
  }
}
