import 'package:flutter/material.dart';
import 'package:crop_crue/screens/scan_page.dart';
import 'package:crop_crue/screens/library_page.dart';

class ScanHistoryEntry {
  final String diseaseName;
  final double confidence;
  final String pathogenType;
  final String mainSymptom;
  final DateTime scannedAt;

  const ScanHistoryEntry({
    required this.diseaseName,
    required this.confidence,
    required this.pathogenType,
    required this.mainSymptom,
    required this.scannedAt,
  });
}

class ScanHistory {
  static final List<ScanHistoryEntry> _entries = [];

  static List<ScanHistoryEntry> get entries =>
      List<ScanHistoryEntry>.unmodifiable(_entries);

  static void add(ScanHistoryEntry entry) {
    _entries.insert(0, entry);
  }
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const HistoryPage());
  }

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final int _selectedIndex = 2;

  // Dark forest green + wheat golden + parrot green theme
  static const Color bgDarkGreen = Color(0xFF071A0E);
  static const Color cardDarkGreen = Color(0xFF173621);
  static const Color cardBorderGreen = Color(0xFF335C3E);
  static const Color wheatGold = Color(0xFFE5B84B);
  static const Color parrotGreen = Color(0xFF7AC142);
  static const Color softMint = Color(0xFFC2D6C8);
  static const Color bottomNavLight = Color(0xFFF3F6F4);
  static const Color bottomNavActivePill = Color(0xFFDDECE2);

  static const List<_HistoryItem> _defaultHistoryItems = [
    _HistoryItem(
      title: 'Yellow Rust',
      dateLabel: 'Today',
      confidenceText: '92%',
      icon: Icons.check_rounded,
    ),
    _HistoryItem(
      title: 'Healthy Wheat Leaf',
      dateLabel: 'Yesterday',
      confidenceText: '95%',
      icon: Icons.eco_rounded,
    ),
    _HistoryItem(
      title: 'Powdery Mildew',
      dateLabel: '3 days ago',
      confidenceText: '87%',
      icon: Icons.grain_rounded,
    ),
    _HistoryItem(
      title: 'Brown Rust',
      dateLabel: 'Last week',
      confidenceText: '85%',
      icon: Icons.grass_rounded,
    ),
    _HistoryItem(
      title: 'Septoria Leaf Blotch',
      dateLabel: 'Last week',
      confidenceText: '89%',
      icon: Icons.eco_rounded,
    ),
  ];

  IconData _iconForDisease(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('healthy')) return Icons.eco_rounded;
    if (lower.contains('powdery') || lower.contains('mildew')) {
      return Icons.grain_rounded;
    }
    if (lower.contains('brown')) return Icons.grass_rounded;
    if (lower.contains('yellow') || lower.contains('stripe')) {
      return Icons.check_rounded;
    }
    return Icons.eco_rounded;
  }

  List<_HistoryItem> get _historyItems {
    final entries = ScanHistory.entries;
    if (entries.isEmpty) return _defaultHistoryItems;

    final liveItems = entries.map((entry) {
      final scannedDate = DateTime(
        entry.scannedAt.year,
        entry.scannedAt.month,
        entry.scannedAt.day,
      );
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final daysAgo = today.difference(scannedDate).inDays;
      final dateLabel = daysAgo <= 0
          ? 'Today'
          : daysAgo == 1
              ? 'Yesterday'
              : '$daysAgo days ago';

      return _HistoryItem(
        title: entry.diseaseName,
        dateLabel: dateLabel,
        confidenceText: '${(entry.confidence * 100).round()}%',
        icon: _iconForDisease(entry.diseaseName),
      );
    });

    final liveTitles = liveItems.map((e) => e.title.toLowerCase()).toSet();
    final remainingDefaults = _defaultHistoryItems.where(
      (item) => !liveTitles.contains(item.title.toLowerCase()),
    );

    return [...liveItems, ...remainingDefaults];
  }

  void _onNavTap(int index) {
    if (index == 2) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const ScanPage()),
      );
      return;
    }

    if (index == 1) {
      Navigator.pushReplacement(
        context,
        LibraryPage.route(),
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
    final historyItems = _historyItems;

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
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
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
                          Icons.eco_rounded,
                          color: wheatGold,
                          size: 21,
                        ),
                        SizedBox(width: 9),
                        Text(
                          'Scan history',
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

                // History cards list
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                    itemCount: historyItems.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _HistoryCard(item: historyItems[index]);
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

class _HistoryItem {
  final String title;
  final String dateLabel;
  final String confidenceText;
  final IconData icon;

  const _HistoryItem({
    required this.title,
    required this.dateLabel,
    required this.confidenceText,
    required this.icon,
  });
}

class _HistoryCard extends StatelessWidget {
  final _HistoryItem item;

  const _HistoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: _HistoryPageState.cardDarkGreen,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: _HistoryPageState.cardBorderGreen,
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
              color: _HistoryPageState.parrotGreen,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _HistoryPageState.wheatGold,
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
                RichText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: item.dateLabel,
                        style: const TextStyle(
                          color: _HistoryPageState.wheatGold,
                        ),
                      ),
                      const TextSpan(
                        text: ' · ',
                        style: TextStyle(color: _HistoryPageState.softMint),
                      ),
                      TextSpan(
                        text: item.confidenceText,
                        style: const TextStyle(
                          color: _HistoryPageState.wheatGold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}