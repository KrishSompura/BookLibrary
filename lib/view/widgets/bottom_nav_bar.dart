import 'dart:io';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/Cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:untitled/aboutus_page.dart';
import 'package:untitled/helpsupport_page.dart';
import 'package:untitled/homeX_page.dart';
import 'package:untitled/home_page.dart';
import 'package:untitled/favourite_page.dart';
import 'package:untitled/login_page.dart';
import 'package:untitled/privacypolicy_page.dart';
import 'package:untitled/profile_page.dart';
import 'package:untitled/share_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BottomNavbarScreen extends StatefulWidget {
  const BottomNavbarScreen({super.key});

  @override
  State<BottomNavbarScreen> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbarScreen> {
  String _email = '';
  String _name = 'Unknown User';
  String? _avatarPath;
  File? _profileImage;
  bool _isDarkMode = false;

  late List<Widget> pages;
  late HomePage1 home;
  late ShareAppPage share;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadUserEmail();
    _loadUserProfile();
    _loadProfileImage();
    _loadThemePreference();
    home = HomePage1();
    share = ShareAppPage();
    pages = [home, share];
  }

  int currentIndex = 0;

  Future<void> _loadUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _email = prefs.getString('user_email') ?? 'Unknown User';
    });
  }

  Future<void> _loadUserProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _name = prefs.getString('NAME') ?? 'Unknown User';
      _avatarPath = prefs.getString('AVATAR_PATH');
    });
  }

  Future<void> _loadProfileImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? imagePath = prefs.getString('profile_image_path');
    if (imagePath != null) {
      setState(() {
        _profileImage = File(imagePath);
      });
    }
  }

  Future<void> _loadThemePreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    });
  }

  Future<void> _saveThemePreference(bool isDark) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDark);
  }

  Future<void> _saveProfileImage(String path) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image_path', path);
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
      await _saveProfileImage(pickedFile.path);
    }
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
      await _saveProfileImage(pickedFile.path);
    }
  }

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
    _saveThemePreference(value);
  }

  @override
  Widget build(BuildContext context) {
    // Define colors based on theme
    final bgColor = _isDarkMode ? const Color(0xff1a1a1a) : Colors.white;
    final textColor = _isDarkMode ? Colors.white : const Color(0xff243642);
    final drawerBgColor = _isDarkMode ? const Color(0xff2d2d2d) : const Color(0xffEADFCB);
    final iconBgColor = _isDarkMode ? const Color(0xff3d3d3d) : const Color(0xff243642);
    final iconColor = _isDarkMode ? Colors.white : const Color(0xffEADFCB);

    return Scaffold(
      key: _scaffoldKey,
      drawer: const BottomNavbarScreen(),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: _isDarkMode ? const Color(0xff121212) : null,
              child: _isDarkMode
                  ? null
                  : Image.asset(
                'assets/images/stakeimg1.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: pages[currentIndex],
              ),
              CurvedNavigationBar(
                backgroundColor: Colors.transparent,
                color: iconBgColor,
                index: currentIndex,
                onTap: (int i) {
                  if (i == 2) {
                    _scaffoldKey.currentState?.openEndDrawer();
                  } else {
                    setState(() {
                      currentIndex = i;
                    });
                  }
                },
                items: [
                  Icon(CupertinoIcons.home, size: 30, color: iconColor),
                  Icon(CupertinoIcons.share, size: 30, color: iconColor),
                  Icon(Icons.menu, size: 30, color: iconColor),
                ],
              ),
            ],
          ),
        ],
      ),
      endDrawer: Container(
        color: Colors.transparent,
        height: 1000,
        width: 280,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(350)),
                child: Container(
                  color: drawerBgColor,
                  child: _isDarkMode
                      ? null
                      : Image.asset('assets/images/stakeimg1.jpg', fit: BoxFit.fill),
                ),
              ),
            ),
            Positioned(
              top: 15,
              right: 0,
              left: 15,
              bottom: 690,
              child: Text(
                'Account',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ),
            Divider(
              color: textColor,
              thickness: 3,
              height: 120,
              endIndent: 110,
              indent: 10,
            ),
            Positioned(
              top: 80,
              left: 10,
              child: GestureDetector(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: _isDarkMode ? const Color(0xff3d3d3d) : Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    image: _avatarPath != null
                        ? DecorationImage(
                      image: FileImage(File(_avatarPath!)),
                      fit: BoxFit.cover,
                    )
                        : null,
                  ),
                  child: _avatarPath == null
                      ? Icon(Icons.person, size: 30, color: iconBgColor)
                      : null,
                ),
              ),
            ),
            Positioned(
              top: 92,
              left: 90,
              right: 0,
              child: Text(
                _name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ),
            Positioned(
              top: 120,
              left: 90,
              right: 0,
              child: Text(
                _email,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            Divider(
              color: textColor,
              thickness: 0.9,
              height: 320,
              endIndent: 10,
              indent: 10,
            ),
            Positioned(
              top: 180,
              left: 10,
              right: 0,
              child: Column(
                children: [
                  _buildDrawerOption(
                    icon: Icons.person,
                    title: 'Profile Details',
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Profile_Page()),
                      ).then((_) {
                        _loadUserProfile();
                      });
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.people,
                    title: 'About us',
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AboutUsPage()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.privacy_tip_rounded,
                    title: 'Privacy & Policy',
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PrivacypolicyPage()),
                      );
                    },
                  ),
                  _buildDrawerOption(
                    icon: Icons.help,
                    title: 'Help & Support',
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FAQPage()),
                      );
                    },
                  ),
                  _buildThemeToggle(
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                  ),
                  _buildDrawerOption(
                    icon: Icons.logout,
                    title: 'Logout',
                    textColor: textColor,
                    iconBgColor: iconBgColor,
                    iconColor: iconColor,
                    onTap: () {
                      logout(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerOption({
    required IconData icon,
    required String title,
    required Color textColor,
    required Color iconBgColor,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(width: 50),
            Icon(Icons.arrow_forward_ios, color: textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle({
    required Color textColor,
    required Color iconBgColor,
    required Color iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: iconColor,
              size: 28,
            ),
          ),
          Text(
            _isDarkMode ? 'Dark Mode' : 'Light Mode',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(width: 10),
          Switch(
            value: _isDarkMode,
            onChanged: _toggleTheme,
            activeColor: iconBgColor,
            inactiveThumbColor: Colors.grey,
          ),
        ],
      ),
    );
  }

  void logout(BuildContext context) async {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: _isDarkMode ? const Color(0xff2d2d2d) : const Color(0xffEADFCB),
            title: Text(
              "Logout",
              style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xff243642)),
            ),
            content: Text(
              "Do you want to logout?",
              style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xff243642)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xff243642)),
                ),
              ),
              TextButton(
                onPressed: () async {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  await prefs.clear();
                  setState(() {
                    _profileImage = null;
                    _avatarPath = null;
                    _name = 'Unknown User';
                    _email = 'Unknown User';
                  });
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const Login_page()),
                        (Route<dynamic> route) => false,
                  );
                },
                child: Text(
                  "Yes",
                  style: TextStyle(color: _isDarkMode ? Colors.white : const Color(0xff243642)),
                ),
              ),
            ],
          );
          },
        );
    }
}
