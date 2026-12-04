import 'package:flutter/material.dart';
import 'package:crop_crue/screens/history_page.dart';
import 'package:crop_crue/screens/scan_page.dart';

class LibraryDiseaseItem {
  final String title;
  final String shortSymptom;
  final String pathogenType;
  final String managementTip;
  final IconData icon;

  const LibraryDiseaseItem({
    required this.title,
    required this.shortSymptom,
    required this.pathogenType,
    required this.managementTip,
    required this.icon,
  });
}

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const LibraryPage());
  }

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final int _selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Dark forest green + wheat golden + parrot green theme
  static const Color bgDarkGreen = Color(0xFF071A0E);
  static const Color cardDarkGreen = Color(0xFF173621);
  static const Color cardBorderGreen = Color(0xFF335C3E);
  static const Color wheatGold = Color(0xFFE5B84B);
  static const Color parrotGreen = Color(0xFF7AC142);
  static const Color softMint = Color(0xFFC2D6C8);
  static const Color bottomNavLight = Color(0xFFF3F6F4);
  static const Color bottomNavActivePill = Color(0xFFDDECE2);

  static const List<LibraryDiseaseItem> _diseases = [
    LibraryDiseaseItem(
      title: 'Yellow Rust',
      shortSymptom: 'Yellow stripes along leaf veins',
      pathogenType: 'Fungal (Puccinia striiformis)',
      managementTip:
          'Use resistant wheat varieties and apply timely triazole or strobilurin fungicides when early pustules appear.',
      icon: Icons.check_rounded,
    ),
    LibraryDiseaseItem(
      title: 'Brown Rust',
      shortSymptom: 'Small orange-brown spots on leaves',
      pathogenType: 'Fungal (Puccinia triticina)',
      managementTip:
          'Monitor upper leaves regularly in mild, humid weather and treat early if incidence crosses action thresholds.',
      icon: Icons.grass_rounded,
    ),
    LibraryDiseaseItem(
      title: 'Powdery Mildew',
      shortSymptom: 'White powdery patches on leaf surface',
      pathogenType: 'Fungal (Blumeria graminis)',
      managementTip:
          'Avoid excessive nitrogen fertilizer and dense canopy spacing; apply sulfur or approved fungicides if severe.',
      icon: Icons.grain_rounded,
    ),
    LibraryDiseaseItem(
      title: 'Septoria Leaf Blotch',
      shortSymptom: 'Tan blotches with tiny dark dots',
      pathogenType: 'Fungal (Zymoseptoria tritici)',
      managementTip:
          'Rotate crops, bury heavily infected crop residue where appropriate, and protect upper leaves during flag-leaf emergence.',
      icon: Icons.eco_rounded,
    ),
    LibraryDiseaseItem(
      title: 'Healthy Wheat Leaf',
      shortSymptom: 'Even green colour, no spots',
      pathogenType: 'No pathogen detected',
      managementTip:
          'Maintain balanced soil nutrition, proper irrigation scheduling, and routine weekly field scouting.',
      icon: Icons.verified_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LibraryDiseaseItem> get _filteredDiseases {
    if (_searchQuery.isEmpty) return _diseases;
    return _diseases.where((item) {
      return item.title.toLowerCase().contains(_searchQuery) ||
          item.shortSymptom.toLowerCase().contains(_searchQuery) ||
          item.pathogenType.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  void _onDiseaseTap(LibraryDiseaseItem item) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: cardDarkGreen,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: cardBorderGreen, width: 1.2),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: parrotGreen,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: wheatGold, width: 1.5),
                    ),
                    child: Icon(item.icon, color: Colors.white, size: 23),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.pathogenType,
                          style: const TextStyle(
                            color: wheatGold,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Key Symptom',
                style: TextStyle(
                  color: softMint,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.shortSymptom,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
              const SizedBox(height: 14),
              const Text(
                'Management & Prevention',
                style: TextStyle(
                  color: softMint,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.managementTip,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onNavTap(int index) {
    if (index == 1) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const ScanPage()),
      );
      return;
    }

    if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const HistoryPage()),
      );
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Profile page will be available soon.'),
          backgroundColor: cardDarkGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredDiseases;

    return Scaffold(
      backgroundColor: bgDarkGreen,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header pill with wheat golden icon & border
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: cardDarkGreen,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: wheatGold, width: 1.3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_rounded,
                          color: wheatGold,
                          size: 21,
                        ),
                        SizedBox(width: 9),
                        Text(
                          'Disease library',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Search bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                    ),
                    cursorColor: wheatGold,
                    decoration: InputDecoration(
                      hintText: 'Search diseases',
                      hintStyle: const TextStyle(
                        color: softMint,
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: wheatGold,
                        size: 21,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.close_rounded,
                                color: softMint,
                                size: 19,
                              ),
                              onPressed: () => _searchController.clear(),
                            )
                          : null,
                      filled: true,
                      fillColor: cardDarkGreen,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: cardBorderGreen,
                          width: 1.2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: wheatGold,
                          width: 1.4,
                        ),
                      ),
                    ),
                  ),
                ),

                // Disease cards list
                Expanded(
                  child: items.isEmpty
                      ? const Center(
                          child: Text(
                            'No matching diseases found.',
                            style: TextStyle(
                              color: softMint,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(18, 2, 18, 24),
                          itemCount: items.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return _DiseaseLibraryCard(
                              item: item,
                              onTap: () => _onDiseaseTap(item),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: bottomNavLight,
          border: Border(
            top: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onNavTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            selectedItemColor: bgDarkGreen,
            unselectedItemColor: const Color(0xFF4A5D50),
            selectedFontSize: 11,
            unselectedFontSize: 10,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.crop_free_rounded,
                  isSelected: _selectedIndex == 0,
                ),
                label: 'Scan',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.menu_book_outlined,
                  isSelected: _selectedIndex == 1,
                ),
                label: 'Library',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.access_time_rounded,
                  isSelected: _selectedIndex == 2,
                ),
                label: 'History',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.person_outline_rounded,
                  isSelected: _selectedIndex == 3,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon({required IconData icon, required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? bottomNavActivePill : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: isSelected ? bgDarkGreen : const Color(0xFF4A5D50),
      ),
    );
  }
}

class _DiseaseLibraryCard extends StatelessWidget {
  final LibraryDiseaseItem item;
  final VoidCallback onTap;

  const _DiseaseLibraryCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _LibraryPageState.cardDarkGreen,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _LibraryPageState.cardBorderGreen,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.28),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Parrot green box with wheat golden border and white icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _LibraryPageState.parrotGreen,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _LibraryPageState.wheatGold,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  item.icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.shortSymptom,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _LibraryPageState.wheatGold,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: _LibraryPageState.softMint,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}