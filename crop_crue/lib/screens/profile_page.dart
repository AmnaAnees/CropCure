
import 'package:flutter/material.dart';
import 'package:crop_crue/screens/home_screen.dart';
import 'package:crop_crue/screens/scan_page.dart';
import 'package:crop_crue/widgets/bottom_nav_bar.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const Color backgroundColor = Color(0xFF061B0D);
  static const Color cardColor = Color(0xFF14311E);
  static const Color borderColor = Color(0xFF284F36);
  static const Color goldColor = Color(0xFFE5B84B);
  static const Color mintColor = Color(0xFF7AE582);
  static const Color lightText = Color(0xFFF3F6F4);
  static const Color mutedText = Color(0xFFB5C5B8);

  String userName = 'CropCure User';
  String userEmail = 'user@example.com';

  void _navigateToPage(int index) {
    if (index == 3) return;

    Widget page;

    switch (index) {
      case 0:
        page = const HomeScreen();
        break;
      case 1:
        page = const ScanPage();
        break;
      case 2:
        page = const LibraryComingSoonPage();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  void _editProfile() {
    final nameController = TextEditingController(text: userName);
    final emailController = TextEditingController(text: userEmail);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Edit Profile',
            style: TextStyle(
              color: lightText,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                style: const TextStyle(color: lightText),
                decoration: _inputDecoration('Full Name'),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: lightText),
                decoration: _inputDecoration('Email Address'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: mutedText),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: goldColor,
                foregroundColor: backgroundColor,
              ),
              onPressed: () {
                if (nameController.text.trim().isNotEmpty &&
                    emailController.text.trim().isNotEmpty) {
                  setState(() {
                    userName = nameController.text.trim();
                    userEmail = emailController.text.trim();
                  });
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    ).then((_) {
      nameController.dispose();
      emailController.dispose();
    });
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: mutedText),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: goldColor),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: cardColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(color: lightText),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: mutedText),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: mutedText),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: goldColor,
                foregroundColor: backgroundColor,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                _showMessage('Connect your logout functionality here.');
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.eco_rounded,
                    color: mintColor,
                    size: 27,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'CropCure',
                    style: TextStyle(
                      color: lightText,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () =>
                        _showMessage('No new notifications'),
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: lightText,
                      size: 25,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'My Profile',
                style: TextStyle(
                  color: lightText,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Manage your personal information',
                style: TextStyle(
                  color: mutedText,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              // Profile Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: borderColor),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF244C31),
                        border: Border.all(
                          color: goldColor,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: goldColor,
                        size: 55,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      userName,
                      style: const TextStyle(
                        color: lightText,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      userEmail,
                      style: const TextStyle(
                        color: mutedText,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: 155,
                      height: 43,
                      child: ElevatedButton.icon(
                        onPressed: _editProfile,
                        icon: const Icon(Icons.edit, size: 17),
                        label: const Text('Edit Profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: goldColor,
                          foregroundColor: backgroundColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Account Settings',
                style: TextStyle(
                  color: lightText,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _buildMenuItem(
                icon: Icons.person_outline_rounded,
                title: 'Personal Information',
                subtitle: 'Manage your account details',
                onTap: _editProfile,
              ),

              _buildMenuItem(
                icon: Icons.settings_outlined,
                title: 'App Settings',
                subtitle: 'Customize your app experience',
                onTap: () => _showMessage('Settings coming soon'),
              ),

              _buildMenuItem(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: 'Choose your preferred language',
                onTap: () => _showMessage('Language settings coming soon'),
              ),

              const SizedBox(height: 20),

              const Text(
                'More',
                style: TextStyle(
                  color: lightText,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _buildMenuItem(
                icon: Icons.info_outline_rounded,
                title: 'About CropCure',
                subtitle: 'Learn more about our application',
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'CropCure',
                    applicationVersion: '1.0.0',
                    applicationLegalese:
                        'Wheat Leaf Disease Detection and Cure Finder',
                  );
                },
              ),

              _buildMenuItem(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
                subtitle: 'Get assistance and support',
                onTap: () => _showMessage('Support section coming soon'),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: _showLogoutDialog,
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFF8A80),
                    side: const BorderSide(
                      color: Color(0xFF8D3939),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'CropCure v1.0.0',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      bottomNavigationBar: CropCureBottomNavBar(
        selectedIndex: 3,
        onItemSelected: _navigateToPage,
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 7,
            ),
            leading: Container(
              height: 43,
              width: 43,
              decoration: BoxDecoration(
                color: const Color(0xFF244C31),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: mintColor,
                size: 22,
              ),
            ),
            title: Text(
              title,
              style: const TextStyle(
                color: lightText,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              subtitle,
              style: const TextStyle(
                color: mutedText,
                fontSize: 11,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios_rounded,
              color: mutedText,
              size: 16,
            ),
          ),
        ),
      ),
    );
  }
}

// Temporary Library screen
class LibraryComingSoonPage extends StatelessWidget {
  const LibraryComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF061B0D),
      body: Center(
        child: Text(
          'Library Coming Soon',
          style: TextStyle(
            color: Color(0xFFF3F6F4),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
