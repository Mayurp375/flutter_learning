import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:untitled/pages/card_pages.dart';
import 'package:untitled/pages/notification.dart';
import 'package:untitled/pages/profilepage.dart';
import 'package:untitled/pages/search_page.dart';
import 'package:untitled/util/utils.dart';

class GnavBar extends StatefulWidget {
  const GnavBar({super.key});

  @override
  State<GnavBar> createState() => _GnavBarState();
}

class _GnavBarState extends State<GnavBar> {
  int _selectedIndex = 0;

  // Define colors as variables for readability
  final Color primaryColor = Utils.customColourByHexadecimal(0xFF723480);
  final Color secondaryColor = Utils.customColourByHexadecimal(0xFFFFFFE3);

  // Use a getter for the list to keep the build method clean
  final List<Widget> _pages = [
    HomePage(),
    NotificationPage(),
    SearchPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Utils.backgroundCustomColourByHexadecimal(),
      appBar: _buildAppBar(),
      // IndexedStack keeps your pages "alive" when switching tabs
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor:Colors.transparent /*Utils.backgroundCustomColourByHexadecimal()*/,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,

      // Lower elevation often looks cleaner with rounded corners
      centerTitle: true,
      title: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Utils.backgroundCustomColourByHexadecimal(),
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Text(
          'GoogleNavBar',
          style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
        ),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      // Use a slight bottom margin to avoid sticking to the screen edge
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF723480),
        borderRadius: BorderRadius.circular(30), // Professional rounded pill
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        // CRITICAL: Fixes overlap with system home bars
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: GNav(
            rippleColor: Colors.white10,
            hoverColor: Colors.white10,
            gap: 8,
            // Adjust this if text overlaps icons
            activeColor: Colors.white,
            iconSize: 24,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            duration: const Duration(milliseconds: 400),
            // tabBackgroundColor: Colors.white.withOpacity(0.1), // Modern glassy look
            color: Colors.white70,
            textStyle: GoogleFonts.lato(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            tabs: const [
              GButton(icon: Icons.home_rounded, text: 'Home'),
              GButton(icon: Icons.favorite_rounded, text: 'Likes'),
              GButton(icon: Icons.search_rounded, text: 'Search'),
              GButton(icon: Icons.person_rounded, text: 'Profile'),
            ],
            selectedIndex: _selectedIndex,
            onTabChange: (index) => setState(() => _selectedIndex = index),
          ),
        ),
      ),
    );
  }
}
