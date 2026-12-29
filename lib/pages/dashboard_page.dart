import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  String selectedCategory = 'All';
  String profileName = '';
  final Set<String> savedPropertyNames = {};

  final Color primaryColor = const Color(0xFF16866A);

  final TextEditingController searchController = TextEditingController();
  final TextEditingController profileNameController = TextEditingController();

  final List<String> categories = ['All', 'House', 'Apartment', 'Room', 'Flat'];

  final List<Map<String, dynamic>> properties = [
    {
      'name': 'Modern Family House',
      'location': 'Baneshwor, Kathmandu',
      'price': 'Rs. 25,000',
      'bedrooms': '3 Bedrooms',
      'type': 'House',
      'image': 'assets/images/room_4.jpeg',
    },
    {
      'name': 'Luxury Apartment',
      'location': 'Lalitpur, Kathmandu',
      'price': 'Rs. 18,000',
      'bedrooms': '2 Bedrooms',
      'type': 'Apartment',
      'image': 'assets/images/room_3.jpeg',
    },
    {
      'name': 'Affordable Room',
      'location': 'Koteshwor, Kathmandu',
      'price': 'Rs. 8,000',
      'bedrooms': '1 Bedroom',
      'type': 'Room',
      'image': 'assets/images/room_2.jpeg',
    },
    {
      'name': 'Beautiful Family Flat',
      'location': 'Boudha, Kathmandu',
      'price': 'Rs. 15,000',
      'bedrooms': '2 Bedrooms',
      'type': 'Flat',
      'image': 'assets/images/room_1.jpg',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    profileNameController.dispose();
    super.dispose();
  }

  Future<void> _showNotifications() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Notifications'),
        content: const Text(
          'You are all caught up. New property alerts will appear here.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _showFilterSheet() async {
    var draftCategory = selectedCategory;
    final category = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filter properties',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: categories.map((category) {
                    return ChoiceChip(
                      label: Text(category),
                      selected: draftCategory == category,
                      onSelected: (selected) {
                        if (selected) {
                          setSheetState(() => draftCategory = category);
                        }
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(sheetContext, 'All'),
                      child: const Text('Reset'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () =>
                          Navigator.pop(sheetContext, draftCategory),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (!mounted || category == null) return;
    setState(() => selectedCategory = category);
  }

  Future<void> _showEditProfileDialog() async {
    profileNameController.text = profileName;
    final updatedName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile'),
        content: TextField(
          key: const ValueKey('profile-name-field'),
          controller: profileNameController,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = profileNameController.text.trim();
              if (name.isNotEmpty) Navigator.pop(dialogContext, name);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (!mounted || updatedName == null) return;
    setState(() => profileName = updatedName);
  }

  void _toggleSavedProperty(Map<String, dynamic> property) {
    final name = property['name'] as String;
    setState(() {
      if (!savedPropertyNames.add(name)) {
        savedPropertyNames.remove(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      homePage(),
      searchPage(),
      savedPage(),
      profilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F8),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // HOME PAGE

  Widget homePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withValues(alpha: 0.12),
                child: Icon(Icons.location_on, color: primaryColor),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Location', style: TextStyle(color: Colors.grey)),
                  Text(
                    'Kathmandu, Nepal',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Notifications',
                onPressed: _showNotifications,
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            'Find Your Perfect Home',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover affordable homes without extra agent fees.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // SEARCH BAR
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Search location or property...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: 'Filter properties',
                onPressed: _showFilterSheet,
                icon: Icon(Icons.tune, color: primaryColor),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 25),

          // CATEGORIES
          const Text(
            'Property Categories',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: primaryColor,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => selectedCategory = category);
                      }
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          // FEATURED PROPERTIES
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured Properties',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              Text(
                '${filteredProperties.length} Properties',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          propertyList(),
        ],
      ),
    );
  }

  // FILTER PROPERTIES

  List<Map<String, dynamic>> get filteredProperties {
    return properties.where((property) {
      final matchesCategory =
          selectedCategory == 'All' || property['type'] == selectedCategory;

      final search = searchController.text.toLowerCase();

      final matchesSearch =
          property['name'].toString().toLowerCase().contains(search) ||
          property['location'].toString().toLowerCase().contains(search);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  // PROPERTY LIST

  Widget propertyList() {
    if (filteredProperties.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Text('No properties found.'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredProperties.length,
      itemBuilder: (context, index) {
        final property = filteredProperties[index];

        return propertyCard(property);
      },
    );
  }

  // PROPERTY CARD

  Widget propertyCard(Map<String, dynamic> property) {
    final propertyName = property['name'] as String;
    final isSaved = savedPropertyNames.contains(propertyName);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(
              property['image'],
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  width: double.infinity,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.home, size: 60, color: Colors.grey),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        propertyName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: isSaved
                          ? 'Remove $propertyName from saved'
                          : 'Save $propertyName',
                      onPressed: () => _toggleSavedProperty(property),
                      icon: Icon(
                        isSaved ? Icons.favorite : Icons.favorite_border,
                        color: isSaved ? Colors.red : Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 17,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      property['location'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      property['price'],
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      property['bedrooms'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH PAGE

  Widget searchPage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Search Properties',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Search by name or location',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: 'Filter properties',
                onPressed: _showFilterSheet,
                icon: Icon(Icons.tune, color: primaryColor),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: filteredProperties.isEmpty
                ? const Center(child: Text('No properties found.'))
                : ListView(
                    children: filteredProperties.map(propertyCard).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  // SAVED PAGE

  Widget savedPage() {
    final savedProperties = properties
        .where((property) => savedPropertyNames.contains(property['name']))
        .toList();

    if (savedProperties.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(children: savedProperties.map(propertyCard).toList()),
      );
    }

    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 70, color: Colors.grey),
          SizedBox(height: 15),
          Text(
            'No Saved Properties Yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Your favourite properties will appear here.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // PROFILE PAGE

  Widget profilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: primaryColor.withValues(alpha: 0.12),
            child: Icon(Icons.person, size: 50, color: primaryColor),
          ),
          const SizedBox(height: 15),
          Text(
            profileName.isEmpty
                ? 'Welcome to GharKhoj'
                : 'Welcome, $profileName',
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Manage your account and preferences.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _showEditProfileDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF16866A),
              foregroundColor: Colors.white,
            ),
            child: const Text('Edit Profile'),
          ),
        ],
      ),
    );
  }
}
