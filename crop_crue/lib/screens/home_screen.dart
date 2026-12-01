
import 'package:flutter/material.dart';

import 'package:crop_crue/screens/scan_page.dart';
import 'package:crop_crue/screens/profile_page.dart';
import 'package:crop_crue/widgets/bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  static const Color background = Color(0xFF06180E);
  static const Color surface = Color(0xFF0B2B1A);
  static const Color surfaceLow = Color(0xFF0E3420);

  static const Color gold = Color(0xFFF2B84B);
  static const Color green = Color(0xFF4ADE80);

  static const Color white = Color(0xFFF4F7F4);
  static const Color muted = Color(0xFFA7C0B0);

  static const Color border = Color(0xFF1D4E34);

  final int _selectedIndex = 0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // GREETING
  String get greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'Good morning!';
    if (hour < 17) return 'Good afternoon!';
    return 'Good evening!';
  }

  // NAVIGATION
  void _onNavItemSelected(int index) {
    if (index == 0) return;

    Widget? page;

    switch (index) {
      case 1:
        page = const ScanPage();
        break;

      case 2:
        page = const LibraryComingSoonPage();
        break;

      case 3:
        page = const ProfilePage();
        break;

      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page!),
    );
  }

  void _openScan() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ScanPage(),
      ),
    );
  }

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProfilePage(),
      ),
    );
  }

  void _showNotification() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('You are all caught up!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget buildBottomNavigation() {
    return CropCureBottomNavBar(
      selectedIndex: _selectedIndex,
      onItemSelected: _onNavItemSelected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Scrollbar(
          controller: _scrollController,
          thumbVisibility: true,
          thickness: 5,
          radius: const Radius.circular(10),
          child: SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 650,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildHeaderSection(),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 22),

                          buildScanCard(),

                          const SizedBox(height: 22),

                          buildWeeklySummary(),

                          const SizedBox(height: 32),

                          buildRecentScans(),

                          const SizedBox(height: 32),

                          buildSeasonalWatch(),

                          const SizedBox(height: 35),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: buildBottomNavigation(),
    );
  }

  // HEADER SECTION
  Widget buildHeaderSection() {
    return Stack(
      children: [
        // BACKGROUND IMAGE
        Positioned.fill(
          child: Image.asset(
            'assets/images/hero_bg1.jpg',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(color: background);
            },
          ),
        ),

        // DARK OVERLAY
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  background.withValues(alpha: 0.65),
                  background.withValues(alpha: 0.90),
                  background,
                ],
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.fromLTRB(
            18,
            17,
            18,
            22,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTopBar(),

              const SizedBox(height: 27),

              // GREETING
              Text(
                greeting,
                style: const TextStyle(
                  color: white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(
                    Icons.wb_sunny_rounded,
                    color: gold,
                    size: 19,
                  ),

                  const SizedBox(width: 9),

                  const Expanded(
                    child: Text(
                      'Ready to check your wheat crop health?',
                      style: TextStyle(
                        color: muted,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // TOP BAR
  Widget buildTopBar() {
    return Row(
      children: [
        Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
          ),
          child: const Icon(
            Icons.eco_rounded,
            color: gold,
            size: 24,
          ),
        ),

        const SizedBox(width: 11),

        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CropCure',
              style: TextStyle(
                color: white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'LEAF DIAGNOSTICS',
              style: TextStyle(
                color: muted,
                fontSize: 9,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        const Spacer(),

        // NOTIFICATION BUTTON
        IconButton(
          onPressed: _showNotification,
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: white,
            size: 22,
          ),
          style: IconButton.styleFrom(
            backgroundColor: surface,
            fixedSize: const Size(42, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
              side: const BorderSide(color: border),
            ),
          ),
        ),

        const SizedBox(width: 9),

        // PROFILE BUTTON
        IconButton(
          onPressed: _openProfile,
          icon: const Icon(
            Icons.person_outline_rounded,
            color: white,
            size: 22,
          ),
          style: IconButton.styleFrom(
            backgroundColor: surface,
            fixedSize: const Size(42, 42),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
              side: const BorderSide(color: border),
            ),
          ),
        ),
      ],
    );
  }

  // PRIMARY SCAN CARD
  Widget buildScanCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Check Your Crop Health',
                  style: TextStyle(
                    color: white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Icon(
                Icons.center_focus_strong_rounded,
                color: green,
                size: 25,
              ),
            ],
          ),

          const SizedBox(height: 11),

          const Text(
            'Place one wheat leaf inside the frame in natural daylight for an instant disease diagnosis.',
            style: TextStyle(
              color: muted,
              fontSize: 13,
              height: 1.7,
            ),
          ),

          const SizedBox(height: 23),

          // SCAN BUTTON
          SizedBox(
            width: double.infinity,
            height: 49,
            child: ElevatedButton.icon(
              onPressed: _openScan,
              icon: const Icon(
                Icons.photo_camera_rounded,
                size: 21,
              ),
              label: const Text(
                'Scan a Leaf',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: background,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),

          const SizedBox(height: 11),

          // GALLERY BUTTON
          SizedBox(
            width: double.infinity,
            height: 49,
            child: OutlinedButton.icon(
              onPressed: _openScan,
              icon: const Icon(
                Icons.photo_library_outlined,
                size: 21,
              ),
              label: const Text(
                'Choose from Gallery',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: surfaceLow,
                foregroundColor: white,
                side: const BorderSide(color: border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WEEKLY SUMMARY
  Widget buildWeeklySummary() {
    return Row(
      children: [
        Expanded(
          child: buildSummaryCard(
            title: 'Scans This Week',
            value: '—',
            subtitle: 'Start tracking scans',
            icon: Icons.eco_rounded,
            iconColor: green,
          ),
        ),

        const SizedBox(width: 13),

        Expanded(
          child: buildSummaryCard(
            title: 'Need Attention',
            value: '—',
            subtitle: 'No alerts recorded',
            icon: Icons.warning_amber_rounded,
            iconColor: gold,
          ),
        ),
      ],
    );
  }

  Widget buildSummaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 135,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Icon(
                icon,
                color: iconColor,
                size: 19,
              ),
            ],
          ),

          const SizedBox(height: 13),

          Text(
            value,
            style: TextStyle(
              color: iconColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,
            maxLines: 2,
            style: const TextStyle(
              color: muted,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // RECENT SCANS
  Widget buildRecentScans() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle(
          'Recent Scans',
          'View All',
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Your scan history will be available here.',
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 15),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 28,
            horizontal: 18,
          ),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: border),
          ),
          child: Column(
            children: [
              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: green.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.history_rounded,
                  color: green,
                  size: 27,
                ),
              ),

              const SizedBox(height: 13),

              const Text(
                'No Recent Scans',
                style: TextStyle(
                  color: white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Your wheat leaf disease detection results will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // SECTION TITLE
  Widget buildSectionTitle(
    String title,
    String action,
    VoidCallback onTap,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: gold,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // SEASONAL WATCH
  Widget buildSeasonalWatch() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle(
          'Seasonal Watch',
          'Open Library',
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LibraryComingSoonPage(),
              ),
            );
          },
        ),

        const SizedBox(height: 15),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DISEASE ICON
              Container(
                height: 75,
                width: 75,
                decoration: BoxDecoration(
                  color: gold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.grass_rounded,
                  color: gold,
                  size: 38,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Septoria Leaf Blotch',
                      style: TextStyle(
                        color: white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Check lower leaves after morning dew for pale tan lesions with dark specks.',
                      style: TextStyle(
                        color: muted,
                        fontSize: 12,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 12),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const LibraryComingSoonPage(),
                          ),
                        );
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Read Cure & Prevention',
                            style: TextStyle(
                              color: gold,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(width: 5),

                          Icon(
                            Icons.arrow_forward_rounded,
                            color: gold,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// LIBRARY PLACEHOLDER
class LibraryComingSoonPage extends StatelessWidget {
  const LibraryComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _HomeScreenState.background,
      appBar: AppBar(
        backgroundColor: _HomeScreenState.surface,
        foregroundColor: _HomeScreenState.white,
        elevation: 0,
        title: const Text('Disease Library'),
      ),
      body: const Center(
        child: Text(
          'Library Page Coming Soon',
          style: TextStyle(
            color: _HomeScreenState.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
